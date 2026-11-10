/*
 * Console-preserving launcher for the locally built headless BlastEm tool.
 *
 * The error mode is process-local and inherited by the child. It prevents
 * Windows critical-error and crash-report dialogs from turning an automated
 * headless run into a desktop interaction. BlastEm still reports failures to
 * its attached virtual console and exits normally.
 */
#ifndef UNICODE
#define UNICODE
#endif
#ifndef _UNICODE
#define _UNICODE
#endif
#include <stdio.h>
#include <stdlib.h>
#include <limits.h>
#include <wchar.h>
#include <windows.h>

static int valid_headless_budget(int argc, wchar_t **argv)
{
	int found = 0;
	for (int index = 1; index < argc; index++) {
		if (wcscmp(argv[index], L"-b") != 0) {
			continue;
		}
		if (found || ++index >= argc || !argv[index][0]) {
			return 0;
		}
		found = 1;
		unsigned long frames = 0;
		for (const wchar_t *digit = argv[index]; *digit; digit++) {
			if (*digit < L'0' || *digit > L'9') {
				return 0;
			}
			unsigned long value = (unsigned long)(*digit - L'0');
			if (frames > ((unsigned long)INT_MAX - value) / 10) {
				return 0;
			}
			frames = frames * 10 + value;
		}
		if (!frames) {
			return 0;
		}
	}
	return found;
}

static int sibling_path(wchar_t *path, size_t capacity)
{
	DWORD length = GetModuleFileNameW(NULL, path, (DWORD)capacity);
	if (!length || length >= capacity) {
		return 0;
	}
	wchar_t *slash = wcsrchr(path, L'\\');
	if (!slash) {
		return 0;
	}
	const wchar_t name[] = L"blastem-headless-core.exe";
	if ((size_t)(slash - path + 1) + _countof(name) > capacity) {
		return 0;
	}
	wcscpy(slash + 1, name);
	return 1;
}

static const wchar_t *argument_tail(void)
{
	const wchar_t *cursor = GetCommandLineW();
	if (*cursor == L'"') {
		cursor++;
		while (*cursor && *cursor != L'"') {
			cursor++;
		}
		if (*cursor == L'"') {
			cursor++;
		}
	} else {
		while (*cursor && *cursor != L' ' && *cursor != L'\t') {
			cursor++;
		}
	}
	return cursor;
}

int wmain(int argc, wchar_t **argv)
{
	SetErrorMode(SEM_FAILCRITICALERRORS | SEM_NOGPFAULTERRORBOX |
		SEM_NOOPENFILEERRORBOX);
	if (!valid_headless_budget(argc, argv)) {
		fputws(L"headless launcher: a positive '-b FRAMES' budget is required\n",
			stderr);
		return 125;
	}

	wchar_t core[MAX_PATH];
	if (!sibling_path(core, _countof(core))) {
		fputws(L"headless launcher: cannot resolve sibling core path\n", stderr);
		return 125;
	}

	const wchar_t *tail = argument_tail();
	size_t command_size = wcslen(core) + wcslen(tail) + 3;
	wchar_t *command = calloc(command_size, sizeof(*command));
	if (!command) {
		fputws(L"headless launcher: command allocation failed\n", stderr);
		return 125;
	}
	swprintf(command, command_size, L"\"%ls\"%ls", core, tail);

	STARTUPINFOW startup = {.cb = sizeof(startup)};
	PROCESS_INFORMATION process = {0};
	BOOL created = CreateProcessW(core, command, NULL, NULL, TRUE, 0, NULL,
		NULL, &startup, &process);
	free(command);
	if (!created) {
		fwprintf(stderr, L"headless launcher: CreateProcess failed (%lu)\n",
			GetLastError());
		return 125;
	}
	WaitForSingleObject(process.hProcess, INFINITE);
	DWORD status = 125;
	GetExitCodeProcess(process.hProcess, &status);
	CloseHandle(process.hThread);
	CloseHandle(process.hProcess);
	if (status != 0) {
		fwprintf(stderr, L"headless launcher: child exit 0x%08lX\n", status);
	}
	return (int)status;
}
