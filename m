Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A25B606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 13:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bhPF5OXG;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iYmoYuxY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 39B0881FF9;
	Thu, 10 Dec 2026 13:40:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PcLGWg1tUMEI; Thu, 10 Dec 2026 13:40:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B512981F79
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796910040;
	b=rhdfEwD9qdghz36nfE+TfOwnjk7/FX15ngl2eFXgHsX3PjBkfJZjCY2mATxk2KvK+Mp9
	 o1piRpoXoDk4uZ9B0LDu88PSjtBv8EYkdFG+FOLtaXp2fiYfRmrK5m/oHWPWUUpDX5r4I
	 DZerl065Cdi0N3ZiltFAQyG7KH0VCnC2Ht9jfDaCVw4kL6inKA7Zw705Gy8nfR8twht2m
	 EYB5SFOn/0nj8280TOjoGdXMSPdQyn/eyPnJI9Ems/8sBJZnGemjU9bXEkILZUBfM8QBB
	 OyJb2/FPmuPrrdEDB31MOzN+6gHu47emUnaRG8NCZH3X0ieGv4Erwd/6RbZ+3BFJ1iQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796910040;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=nr3vRiA7BJrIPH7j8fOD4BaNGUE2Duu44xpQRXjmxwM=;
	b=Drb3+1iuqcjGHU8vxCTe0YWTxFMAH1NlNerEKYEPnekAk9EQrOzmFy5r25S2E3KXkjrK
	 3lN1eRx8Nmzh1Nwu8KYWOT02xe9PoL+VFg+zyl9lDDk3cAVrXH4f9HFjnlSfwLTmJ+2+t
	 thYRd18b/8hBq7tHqO+FyCflcJzEjDiVrbrgcRylklf5SI4PahT+AyH/BXANrA+ep84dP
	 9qcp8y2KqRChBwUVN8HtS8GfDU2hvRa2Fj3WtdSZyQkLSyXtLY4vsnesNVqzbSpsxXNI/
	 CIAp0MvOEd+Anh6uJSXaHfSXvOxiaGpKddnwJbTqJBaxWcnAV/PhIoMdzYt/oXeMqHA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796910040;
	bh=nr3vRiA7BJrIPH7j8fOD4BaNGUE2Duu44xpQRXjmxwM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bhPF5OXGih4XLqqYZYWYXng77iHZjbB74TIMf62nB2VTL2NJkw517gGjskVde9hRL
	 2FGAYCYSUjllMyb9eXOeBEZGMojqcQSrdQXvb79WiUlP8Rv0FD/iB4I+Ta5NAvqe/v
	 zQ3bYAPWXBh7q6oRdp4zTijxJQkyZw9iT1cP7e1mkZIojmWCGaFV8x7l6d0C1jeTHg
	 F/AoNt+j3K4ntNb7XBgpm8fbDOB6G7+GXRq1wjUkTX5vSbvAiJ5kXK92Ro2zLUkWNt
	 5xd3RR9qsnqVAZj3TP4KU+/q7VkRUAPaHSVLDh/lWAI0P5hkBGvx6ckhputfTVCpIA
	 dzB19nfQ8kiMg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B512981F79;
	Thu, 10 Dec 2026 13:40:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C430C478
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:40:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A9F91606A8
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:40:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ey9Veuq2_Bs2 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 13:40:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B6AC560821
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=iYmoYuxY
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B6AC560821
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:40:29 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4deb7e5518aso1659613f8f.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 05:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796910028; x=1797514828;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nr3vRiA7BJrIPH7j8fOD4BaNGUE2Duu44xpQRXjmxwM=;
 b=iYmoYuxYBdJcLvhmIJNqj80MYyspagiwK0joXVAm7ujrUS9czktQdUlpWy1vzfUuGJ
 p9ZYx3zR5pOZ1RKlEg3+TvJqLHNYGodxD93n0zYicTIOlBWXuczIuKGWM6P+tSdOe8pv
 T7hl8uC4qt9w4nDqMS48bhfOwOgdrdF/StxticZ5/EKrf3/Q5ZWkeS0GBWxFj5YMi3WM
 wE+P9d8bnTKtgRrTE5MTQYhzdegEuOGZ4I3Bj7h1DE8pH1cdHOLltF1NpnpVWSBJykea
 mPDsspRxr7Xye9h60oFreY0PX4JXU7h+1BOfjTaYBhFx6Js70OLQArnpFO5CfS6tPXF9
 9S2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796910028; x=1797514828;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nr3vRiA7BJrIPH7j8fOD4BaNGUE2Duu44xpQRXjmxwM=;
 b=KbVcSTii1IYLQkGc0pr9713fMUGvnRITvDMbLRgfhHza4Or2Whp8sTm2tqmBLsxBhP
 4np1ZvOfguSR/7wJHXShciv28aZsFoOR4YPWlBE5O8sMBLus4AAh4JKK1+qf9SAutKiA
 sNAiVoQ0PeVlj2VGQoD1ePYVb9s5JB55ADteAqHtTG7vOKIVjSQfwOxpEIGR277PTP55
 qjQ8vWprobiBNAJGJcXHIC40j9Y3aR+43VDo6uHoKWZ6j79cGBvagnf34smwWB4sngDK
 YWue58eaGPtbqPMivgtf0qC1S7NDPRaRrTQJSzEhKWtpnbMUgG00RsjHVdOgL/IpUtyr
 4IVw==
X-Gm-Message-State: AB4q+uERCYlx/A+uue2u+wuOzI+B6eItTaPTsI1p3CQxlIUMdobf0euE
 cJgaFotCEdlYQVnAMqfSBQm9ZqFEmrhXPrZDefkzlSyO1b+SR1rpb8H7BaFgBMHm15c=
X-Gm-Gg: AZFdTZd/k+ejCCE4Mtv0i0MQODNvRl4GbHIPLxOM143EgyAIzQn5FdQdgPWSvhITyCy
 uzLZYhI/3F7PHbEEyUYYuvCVCApln4JURKt+wOJTG1Hit693QMGYbd3DDNC5O/uuY7LBKz+tM1V
 prs01eIeCTA5Yc1xcJvJKmiEkjbF9JS/wyMl2oKVJxbuCS3zPDSbJxmEap22xVDPoYuXRvTmj9N
 OPULt0pygp6rXYfn2bSsSANzBcFNbWhsNOmHw1pwosu0dPNx9ag6OlxgpXAWiv7a3GyVuTbNZD6
 kja5UlLNCMA5L/FZnF3opDiAlp9BMpa/bHhuFfjcdOst+P4kpcJm7pwGl3WGCurLJmKRp8DiN7m
 9QZv51rQtAADuY1UephMCOFrYKV/94sMpeP95QuhuWD5w3bS6Q0zhrhOBDDJpS4UQhCjlVBlJtW
 FVJc0PBNH9Sg5N/2yRBFm3EFVHFewmOSIaE5JIQg8EmuOwnh/iB7xAh+bFLlF2LrD+x8dEjcMi3
 qJ9TkczaNO34/fORKPYIe1Ibk6I8OHciiCXFkJ6zFGCi5PaDnehV1TWjP5BBt6xpc0o9QT93kqI
 B04m4gDti9DuxKNIdJ/eQia+cSTY/71MBD1mC3l99a5aTl5zEmU=
X-Received: by 2002:a5d:5f44:0:b0:4bb:c85e:d565 with SMTP id
 ffacd0b85a97d-4e04b4a300emr11133499f8f.55.1796910028050; 
 Thu, 10 Dec 2026 05:40:28 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029006aa2sm13409243f8f.37.2026.12.10.05.40.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 05:40:27 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 10 Dec 2026 14:40:02 +0100
Subject: [PATCH 2/4] buildman: read the commit list without patman
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-remove-patman-v1-2-d1be3b14b16d@baylibre.com>
References: <20261210-remove-patman-v1-0-d1be3b14b16d@baylibre.com>
In-Reply-To: <20261210-remove-patman-v1-0-d1be3b14b16d@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>, Moteen Shah <m-shah@ti.com>, 
 Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Johan Jonker <jbx6244@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Peter Robinson <pbrobinson@gmail.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796910025; l=20365;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=XExQ3D+tmbIIwjA/2PbnrxVPV2xWYgdlkKxPz55Fj9E=;
 b=ufZ0ZE53qORdw+OsliEjpXaAH0T3t/xRJTSiUKvPVRV3NIgxcy0lf2VX4+gA2Sb04VfryRKiM
 ufICp38xTRsCGdTwtIsv2rm2pUn49kRA1IOBTfSKQ2LDdrTHtrfBS0q
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

buildman only needs the hash and subject of each commit, but runs
patman's commit parser to get them. Ask git for '%H %s' instead, so
that buildman no longer needs tools/patman or patch-manager.

Pass --no-show-signature to keep gpg output out of the list when
log.showSignature is set.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 tools/buildman/control.py     |  92 +++++++++++++++++-------------
 tools/buildman/func_test.py   | 129 +++++-------------------------------------
 tools/buildman/pyproject.toml |   3 +-
 tools/buildman/test.py        | 108 +++++++++++++++++++++++++++++++++--
 4 files changed, 173 insertions(+), 159 deletions(-)

diff --git a/tools/buildman/control.py b/tools/buildman/control.py
index d8f64833c496..dc359f723d27 100644
--- a/tools/buildman/control.py
+++ b/tools/buildman/control.py
@@ -7,6 +7,7 @@
 This holds the main control logic for buildman, when not running tests.
 """
 
+from dataclasses import dataclass
 import getpass
 import multiprocessing
 import os
@@ -20,7 +21,6 @@ from buildman import bsettings
 from buildman import cfgutil
 from buildman import toolchain
 from buildman.builder import Builder
-from patman import patchstream
 from u_boot_pylib import command
 from u_boot_pylib import gitutil
 from u_boot_pylib import terminal
@@ -86,13 +86,50 @@ def get_action_summary(is_summary, commit_count, selected, threads, jobs):
             f'{jobs} job{get_plural(jobs)} per thread)')
     return msg
 
+
+@dataclass
+class Commit:
+    """A commit to be built
+
+    Attributes:
+        hash (str): Full commit hash
+        subject (str): Subject line of the commit
+        sequence (int): Position of the commit in the list, starting from 0
+    """
+    hash: str
+    subject: str
+    sequence: int
+
+
+def get_commits(branch, count, git_dir):
+    """Get the commits to build, oldest first
+
+    Args:
+        branch (str): Name of branch or range to list commits from
+        count (int): Maximum number of commits to list
+        git_dir (str): Git directory to use, e.g. './.git'
+
+    Returns:
+        list of Commit: Commits to build
+    """
+    cmd = gitutil.log_cmd(branch, git_dir=git_dir, reverse=True, count=count)
+    # Keep the trailing '--' last
+    cmd[-1:-1] = ['--no-show-signature', '--format=%H %s']
+    stdout = command.output(*cmd)
+    commits = []
+    for seq, line in enumerate(stdout.splitlines()):
+        commit_hash, _, subject = line.partition(' ')
+        commits.append(Commit(commit_hash, subject, seq))
+    return commits
+
+
 # pylint: disable=R0913
-def show_actions(series, why_selected, boards_selected, output_dir,
+def show_actions(commits, why_selected, boards_selected, output_dir,
                  board_warnings, step, threads, jobs, verbose):
     """Display a list of actions that we would take, if not a dry run.
 
     Args:
-        series: Series object
+        commits (list of Commit): Commits to build, or None if none
         why_selected: Dictionary where each key is a buildman argument
                 provided by the user, and the value is the list of boards
                 brought in by that argument. For example, 'arm' might bring
@@ -110,16 +147,11 @@ def show_actions(series, why_selected, boards_selected, output_dir,
     col = terminal.Color()
     print('Dry run, so not doing much. But I would do this:')
     print()
-    if series:
-        commits = series.commits
-    else:
-        commits = None
     print(get_action_summary(False, count_build_commits(commits, step),
                              boards_selected, threads, jobs))
     print(f'Build directory: {output_dir}')
     if commits:
-        for upto in range(0, len(series.commits), step):
-            commit = series.commits[upto]
+        for commit in commits[::step]:
             print('   ', col.build(col.YELLOW, commit.hash[:8], bright=False), end=' ')
             print(commit.subject)
     print()
@@ -249,9 +281,6 @@ def count_commits(branch, count, col, git_dir):
 def determine_series(selected, col, git_dir, count, branch, work_in_output):
     """Determine the series which is to be built, if any
 
-    If there is a series, the commits in that series are numbered by setting
-    their sequence value (starting from 0). This is used by tests.
-
     Args:
         selected (list of Board): List of Board objects that are marked
             selected
@@ -262,12 +291,7 @@ def determine_series(selected, col, git_dir, count, branch, work_in_output):
         work_in_output (bool): True to work in the output directory
 
     Returns:
-        Series: Series to build, or None for none
-
-    Conflicting tags are not a problem for buildman, since it does not use
-    them. For example, Series-version is not useful for buildman. On the
-    other hand conflicting tags will cause an error. So allow later tags
-    to overwrite earlier ones by setting allow_overwrite=True
+        list of Commit: Commits to build, or None for none
     """
 
     # Work out how many commits to build. We want to build everything on the
@@ -283,15 +307,8 @@ def determine_series(selected, col, git_dir, count, branch, work_in_output):
                                '-w can only be used with a single commit'))
 
     if branch:
-        series = patchstream.get_metadata_for_list(branch,
-                git_dir, count, series=None, allow_overwrite=True)
-
-        # Number the commits for test purposes
-        for i, commit in enumerate(series.commits):
-            commit.sequence = i
-    else:
-        series = None
-    return series
+        return get_commits(branch, count, git_dir)
+    return None
 
 
 def do_fetch_arch(toolchains, col, fetch_arch):
@@ -446,17 +463,17 @@ def determine_boards(brds, args, col, opt_boards, exclude_list):
     return selected, why_selected, board_warnings
 
 
-def adjust_args(args, series, selected):
+def adjust_args(args, commits, selected):
     """Adjust arguments according to various constraints
 
     Updates verbose, show_errors, threads, jobs and step
 
     Args:
         args (Namespace): Namespace object to adjust
-        series (Series): Series being built / summarised
+        commits (list of Commit): Commits being built / summarised
         selected (list of Board): List of Board objects that are marked
     """
-    if not series and not args.dry_run:
+    if not commits and not args.dry_run:
         args.verbose = True
         if not args.summary:
             args.show_errors = True
@@ -470,7 +487,7 @@ def adjust_args(args, series, selected):
                 len(selected) - 1) // len(selected))
 
     if not args.step:
-        args.step = len(series.commits) - 1
+        args.step = len(commits) - 1
 
     # We can't show function sizes without board details at present
     if args.show_bloat:
@@ -753,15 +770,15 @@ def do_buildman(args, toolchains=None, make_func=None, brds=None,
         show_arch(brds)
         return 0
 
-    series = determine_series(selected, col, git_dir, args.count,
-                              args.branch, args.work_in_output)
+    commits = determine_series(selected, col, git_dir, args.count,
+                               args.branch, args.work_in_output)
 
-    adjust_args(args, series, selected)
+    adjust_args(args, commits, selected)
 
     # For a dry run, just show our actions as a sanity check
     if args.dry_run:
-        show_actions(series, why_selected, selected, output_dir, board_warnings,
-                     args.step, args.threads, args.jobs,
+        show_actions(commits, why_selected, selected, output_dir,
+                     board_warnings, args.step, args.threads, args.jobs,
                      args.verbose)
         return 0
 
@@ -800,5 +817,4 @@ def do_buildman(args, toolchains=None, make_func=None, brds=None,
     if args.process_limit:
         wait_for_process_limit(args.process_limit)
 
-    return run_builder(builder, series.commits if series else None,
-                       brds.get_selected_dict(), args)
+    return run_builder(builder, commits, brds.get_selected_dict(), args)
diff --git a/tools/buildman/func_test.py b/tools/buildman/func_test.py
index fce615ba8b83..83929bab4a56 100644
--- a/tools/buildman/func_test.py
+++ b/tools/buildman/func_test.py
@@ -56,117 +56,14 @@ f2ccf03 patman: Correct unit tests to run correctly
 d073747 patman: Support the 'reverse' option for 'git log
 """
 
-commit_log = ["""commit 7f6b8315d18f683c5181d0c3694818c1b2a20dcd
-Author: Masahiro Yamada <yamada.m@jp.panasonic.com>
-Date:   Fri Aug 22 19:12:41 2014 +0900
-
-    buildman: refactor help message
-
-    "buildman [options]" is displayed by default.
-
-    Append the rest of help messages to parser.usage
-    instead of replacing it.
-
-    Besides, "-b <branch>" is not mandatory since commit fea5858e.
-    Drop it from the usage.
-
-    Signed-off-by: Masahiro Yamada <yamada.m@jp.panasonic.com>
-""",
-"""commit d0737479be6baf4db5e2cdbee123e96bc5ed0ba8
-Author: Simon Glass <sjg@chromium.org>
-Date:   Thu Aug 14 16:48:25 2014 -0600
-
-    patman: Support the 'reverse' option for 'git log'
-
-    This option is currently not supported, but needs to be, for buildman to
-    operate as expected.
-
-    Series-changes: 7
-    - Add new patch to fix the 'reverse' bug
-
-    Series-version: 8
-
-    Change-Id: I79078f792e8b390b8a1272a8023537821d45feda
-    Reported-by: York Sun <yorksun@freescale.com>
-    Signed-off-by: Simon Glass <sjg@chromium.org>
-
-""",
-"""commit 1d097f9ab487c5019152fd47bda126839f3bf9fc
-Author: Simon Glass <sjg@chromium.org>
-Date:   Sat Aug 9 11:44:32 2014 -0600
-
-    patman: Fix indentation in terminal.py
-
-    This code came from a different project with 2-character indentation. Fix
-    it for U-Boot.
-
-    Series-changes: 6
-    - Add new patch to fix indentation in teminal.py
-
-    Change-Id: I5a74d2ebbb3cc12a665f5c725064009ac96e8a34
-    Signed-off-by: Simon Glass <sjg@chromium.org>
-
-""",
-"""commit f2ccf03869d1e152c836515a3ceb83cdfe04a105
-Author: Simon Glass <sjg@chromium.org>
-Date:   Sat Aug 9 11:08:24 2014 -0600
-
-    patman: Correct unit tests to run correctly
-
-    It seems that doctest behaves differently now, and some of the unit tests
-    do not run. Adjust the tests to work correctly.
-
-     ./tools/patman/patman --test
-    <unittest.result.TestResult run=10 errors=0 failures=0>
-
-    Series-changes: 6
-    - Add new patch to fix patman unit tests
-
-    Change-Id: I3d2ca588f4933e1f9d6b1665a00e4ae58269ff3b
-
-""",
-"""commit db6e6f2f9331c5a37647d6668768d4a40b8b0d1c
-Author: Simon Glass <sjg@chromium.org>
-Date:   Sat Aug 9 12:06:02 2014 -0600
-
-    patman: Remove the -a option
-
-    It seems that this is no longer needed, since checkpatch.pl will catch
-    whitespace problems in patches. Also the option is not widely used, so
-    it seems safe to just remove it.
-
-    Series-changes: 6
-    - Add new patch to remove patman's -a option
-
-    Suggested-by: Masahiro Yamada <yamada.m@jp.panasonic.com>
-    Change-Id: I5821a1c75154e532c46513486ca40b808de7e2cc
-
-""",
-"""commit 39403bb4f838153028a6f21ca30bf100f3791133
-Author: Simon Glass <sjg@chromium.org>
-Date:   Thu Aug 14 21:50:52 2014 -0600
-
-    patman: Use --no-pager' to stop git from forking a pager
-
-""",
-"""commit 4aca821e27e97925c039e69fd37375b09c6f129c
-Author: Simon Glass <sjg@chromium.org>
-Date:   Fri Aug 22 15:57:39 2014 -0600
-
-    patman: Avoid changing the order of tags
-
-    patman collects tags that it sees in the commit and places them nicely
-    sorted at the end of the patch. However, this is not really necessary and
-    in fact is apparently not desirable.
-
-    Series-changes: 9
-    - Add new patch to avoid changing the order of tags
-
-    Series-version: 9
-
-    Suggested-by: Masahiro Yamada <yamada.m@jp.panasonic.com>
-    Change-Id: Ib1518588c1a189ad5c3198aae76f8654aed8d0db
-"""]
+commit_log = """7f6b8315d18f683c5181d0c3694818c1b2a20dcd buildman: refactor help message
+d0737479be6baf4db5e2cdbee123e96bc5ed0ba8 patman: Support the 'reverse' option for 'git log'
+1d097f9ab487c5019152fd47bda126839f3bf9fc patman: Fix indentation in terminal.py
+f2ccf03869d1e152c836515a3ceb83cdfe04a105 patman: Correct unit tests to run correctly
+db6e6f2f9331c5a37647d6668768d4a40b8b0d1c patman: Remove the -a option
+39403bb4f838153028a6f21ca30bf100f3791133 patman: Use --no-pager' to stop git from forking a pager
+4aca821e27e97925c039e69fd37375b09c6f129c patman: Avoid changing the order of tags
+"""
 
 TEST_BRANCH = '__testbranch'
 
@@ -301,11 +198,13 @@ class TestFunctional(unittest.TestCase):
             return command.CommandResult(return_code=0)
         elif args[-1] == 'upstream/master..%s' % self._test_branch:
             return command.CommandResult(return_code=0, stdout=commit_shortlog)
-        elif args[:3] == ['--no-color', '--no-decorate', '--reverse']:
-            if args[-1] == self._test_branch:
-                count = int(args[3][2:])
+        elif '--format=%H %s' in args:
+            if self._test_branch in args:
+                count = [int(arg[2:]) for arg in args
+                         if arg[:2] == '-n' and arg[2:].isdigit()][0]
+                lines = commit_log.splitlines(keepends=True)
                 return command.CommandResult(return_code=0,
-                                            stdout=''.join(commit_log[:count]))
+                                             stdout=''.join(lines[:count]))
 
         # Not handled, so abort
         print('git log', args)
diff --git a/tools/buildman/pyproject.toml b/tools/buildman/pyproject.toml
index 8a27bbaf1672..820d6a4dfe7a 100644
--- a/tools/buildman/pyproject.toml
+++ b/tools/buildman/pyproject.toml
@@ -10,8 +10,7 @@ authors = [
 ]
 dependencies = [
     "filelock >= 3.0.12",
-    "u_boot_pylib >= 0.0.6",
-    "patch-manager >= 0.0.6"
+    "u_boot_pylib >= 0.0.6"
 ]
 description = "Buildman build tool for U-Boot"
 readme = "README.rst"
diff --git a/tools/buildman/test.py b/tools/buildman/test.py
index 7ee9496ffb36..c2b2e8724688 100644
--- a/tools/buildman/test.py
+++ b/tools/buildman/test.py
@@ -18,7 +18,6 @@ from buildman import builder
 from buildman import cfgutil
 from buildman import control
 from buildman import toolchain
-from patman import commit
 from u_boot_pylib import command
 from u_boot_pylib import terminal
 from u_boot_pylib import test_util
@@ -143,13 +142,11 @@ class TestBuild(unittest.TestCase):
         self.commits = []
         sequence = 0
         for commit_info in commits:
-            comm = commit.Commit(commit_info[0])
-            comm.subject = commit_info[1]
+            comm = control.Commit(commit_info[0], commit_info[1], sequence)
             comm.return_code = commit_info[2]
             comm.error_list = commit_info[3]
             if sequence < 6:
                  comm.error_list += [migration]
-            comm.sequence = sequence
             sequence += 1
             self.commits.append(comm)
 
@@ -178,6 +175,7 @@ class TestBuild(unittest.TestCase):
         self.base_dir = tempfile.mkdtemp()
         if not os.path.isdir(self.base_dir):
             os.mkdir(self.base_dir)
+        self.repo = os.path.join(self.base_dir, 'repo')
 
         self.cur_time = 0
         self.valid_pids = []
@@ -1081,6 +1079,108 @@ class TestBuild(unittest.TestCase):
         self.assertEqual('', next(lines))
         self.assertEqual('##done', next(lines))
 
+    def _git(self, *args):
+        """Run git in the test repository
+
+        Args:
+            args (list of str): Arguments to pass to git
+
+        Returns:
+            str: Output from git
+        """
+        return command.output('git', '-C', self.repo, '-c', 'user.name=Test',
+                              '-c', 'user.email=test@example.com',
+                              '-c', 'commit.gpgsign=false', *args)
+
+    def _make_repo(self, subjects):
+        """Create a git repository with one empty commit per subject
+
+        Args:
+            subjects (list of str): Subject of each commit, oldest first
+
+        Returns:
+            str: Path to the .git directory
+        """
+        command.output('git', 'init', '-q', self.repo)
+        for subject in subjects:
+            self._git('commit', '-q', '--allow-empty', '--allow-empty-message',
+                      '-m', subject)
+        return os.path.join(self.repo, '.git')
+
+    def _check_commits(self, got, revs, subjects):
+        """Check a list of commits against the expected revisions
+
+        Args:
+            got (list of control.Commit): Commits to check
+            revs (list of str): Expected revisions, oldest first
+            subjects (list of str): Expected subjects, oldest first
+        """
+        self.assertEqual(len(revs), len(got))
+        for seq, (comm, rev, subject) in enumerate(zip(got, revs, subjects)):
+            self.assertEqual(self._git('rev-parse', rev).strip(), comm.hash)
+            self.assertEqual(subject, comm.subject)
+            self.assertEqual(seq, comm.sequence)
+
+    def testGetCommits(self):
+        """Test listing commits, oldest first and limited by the count"""
+        subjects = ['first', 'second',
+                    "third: 'quotes' & double  spaces, ünicode"]
+        git_dir = self._make_repo(subjects)
+        self._check_commits(control.get_commits('HEAD', 2, git_dir),
+                            ['HEAD~', 'HEAD'], subjects[1:])
+        self._check_commits(control.get_commits('HEAD', 5, git_dir),
+                            ['HEAD~2', 'HEAD~', 'HEAD'], subjects)
+
+    def testGetCommitsEmptySubject(self):
+        """Test listing a commit with an empty commit message"""
+        git_dir = self._make_repo(['first', ''])
+        self._check_commits(control.get_commits('HEAD', 2, git_dir),
+                            ['HEAD~', 'HEAD'], ['first', ''])
+
+    def testGetCommitsBranchLikeDir(self):
+        """Test listing a branch with the same name as a directory"""
+        git_dir = self._make_repo(['first'])
+        os.mkdir(os.path.join(self.repo, 'test'))
+        tools.write_file(os.path.join(self.repo, 'test', 'file'), b'')
+        self._git('add', 'test')
+        self._git('commit', '-q', '-m', 'add test dir')
+        self._git('branch', 'test')
+
+        # git resolves paths relative to the current directory
+        cwd = os.getcwd()
+        os.chdir(self.repo)
+        try:
+            got = control.get_commits('test', 1, git_dir)
+        finally:
+            os.chdir(cwd)
+        self._check_commits(got, ['test'], ['add test dir'])
+
+    def testGetCommitsShowSignature(self):
+        """Test that log.showSignature does not add lines to the list"""
+        git_dir = self._make_repo(['first'])
+        tree = self._git('rev-parse', 'HEAD^{tree}').strip()
+        parent = self._git('rev-parse', 'HEAD').strip()
+
+        # A bogus signature is enough to make git run gpg and print its output
+        fname = os.path.join(self.base_dir, 'signed')
+        tools.write_file(fname, (
+            f'tree {tree}\n'
+            f'parent {parent}\n'
+            'author Test <test@example.com> 0 +0000\n'
+            'committer Test <test@example.com> 0 +0000\n'
+            'gpgsig -----BEGIN PGP SIGNATURE-----\n'
+            ' \n'
+            ' iQEzBAABCAAdFiEE\n'
+            ' -----END PGP SIGNATURE-----\n'
+            '\n'
+            'signed commit\n').encode('utf-8'))
+        signed = self._git('hash-object', '-t', 'commit', '-w', fname).strip()
+        self._git('update-ref', 'HEAD', signed)
+        self._git('config', 'log.showSignature', 'true')
+
+        self._check_commits(control.get_commits('HEAD', 2, git_dir),
+                            ['HEAD~', 'HEAD'], ['first', 'signed commit'])
+
 
 if __name__ == "__main__":
     unittest.main()

-- 
2.34.1

