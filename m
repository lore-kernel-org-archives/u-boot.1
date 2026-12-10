Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A070B606A32F
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 13:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GBJMgj8r;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=H8CmoNKd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7459781F65;
	Thu, 10 Dec 2026 13:40:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SYijCD8DOaxj; Thu, 10 Dec 2026 13:40:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ABC5081F7A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796910043;
	b=eblb5kQg1FWGQd7lwnMfH4o8n41WxUpNXkdOce1po37ux0i6+EFACsChXJxSibs3yzrw
	 nMLv5EEdF4bmI+DvG5i3POoTjbjC9MglpUBvm5eDKiG3kBvwEdyGAOJLoPapsF/WZBC7P
	 +87dScA/PljVLqVj6zc9OzzbQe4oXL6a2Fz/pTsepqMFf1078rb2B1hpfxLU6xwTCKvnz
	 R8qzago09FqrIMVub9b2IxsSHc04l2N9XEGIF0IZIXkDpM2DcQ3o87kFEKc0ZsLkVGmjc
	 CY0rqv+d7cK6TS/ZoCnvZfYIHcM5wRenJyFlrUZwnLLwpyEpa27Te0ZqWU2IyD6R3NQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796910043;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7DrS+HAnYwHtb7hmoTLr7HU2nwdGrJcXDWGj7Rj9apo=;
	b=WrXQvRCTyYTCtFZTzzJGP+nsk5H/KhgVW03hNnso5qC+hxMLTS09seOwDbo7/1DyMqIr
	 JJhSCpVlqldYeem9khlt0y6HE0DUbiBSQegi/HyekitBpIrfB42tf4WGujptxwytJQgFF
	 w5QnfXlQcpghlEFdf0HL2Dv+2LFVgTWhDR/hIk4rVQnY1sLpP3Xe2Y29lTe1stFAxtw4k
	 4NkT8/7ok4JjPFnwYD8bV7GV6Khn1wWpS3RXUut/YyH/WKEBqkO7cP3tnDDIanIubRY8U
	 yiP8S84ZijcUECV0+p5MJKP/EG9UtgcVp4G+GL4WlqRS7H5MfVODhVX+fPrcyQU1HWQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=H8CmoNKd;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796910042;
	bh=7DrS+HAnYwHtb7hmoTLr7HU2nwdGrJcXDWGj7Rj9apo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GBJMgj8rPyskkK4IpUVAYx/vusuaV4qZY8R/5Laaaumj0L2am4jkfSPvI0tFPec4V
	 RfGT5/g5eS84ZSpyBLfY+vGw/IlJ+BR9wbG/YE5bUs60v671ZJjBA/3dxxFS56t7NX
	 EqdCHMGOw46fEO6/Z9e60POrbzw8u0vASl5Ys/KJ3U5D1yekoLv+eaftkI5Ak0TS3a
	 9lfFZlCybggL5nypjbkDfnyYeKn84sfwdUXP52sQhhM6GcihJ3G0Kg6tUWT9W209jf
	 ZTT2Jvz/n+IMD2IbnlQ5QN0g5HUC2TfL44EvgqwTe9OOAQBZAnMO8ZK9nXyK2WLMfd
	 tVEI49x+Vqpnw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ABC5081F7A;
	Thu, 10 Dec 2026 13:40:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B8DA7325
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:40:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9273B81F8E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:40:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wmHF9o_AVHMP for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 13:40:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1F43481F2F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=H8CmoNKd
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1F43481F2F
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:40:32 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so1850578f8f.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 05:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796910031; x=1797514831;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7DrS+HAnYwHtb7hmoTLr7HU2nwdGrJcXDWGj7Rj9apo=;
 b=H8CmoNKd3oYcgKetdbfOj7JJTpnfZUEehlSqrovKpa4Xt4sTwDQxfenJ7zsDRjjQ0J
 JH5kcUC6NdajWZ5PSAbB0FE3lTiKmLN8GG7GZB/2B2faAFMCSw/cV4ig+tfbIk8PypWv
 lAqoMJjGqMaIKouluoeuBQzsskK0HFKVW6Q1U0bcWqWOyP/dUpdWqSP4/A7PbYITLfts
 tN05QrIPvxIl/8pVBQjAKjlRT7Lz+T95mEB/o6MtajIefau8XN45OpBaU20j/rgLf+nb
 4ZqCeIpf/x4+vjBrfoBnif7U7NPUDnkSAj6OMAlSpF0xNgdRYJTDpHPD8egblV2Nwq1J
 0RDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796910031; x=1797514831;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7DrS+HAnYwHtb7hmoTLr7HU2nwdGrJcXDWGj7Rj9apo=;
 b=AFvo67RvW2fnAoazA7z/H/J00LjLYUK0AdcM5wLzgXH+QO8BgZvN9t/AO8WIiRhdE+
 821Sqpg0n8FBrgte0kBvVwzp/W3h9cO8I6YrlieEGgC4mgzK/eegOvh0pbP2ZHMMuxoo
 fCOiajke8Y2GvfiqXOmHe9X0sRC49N5e9bjA6R1JNuUOqKgIo1QCQKgZoajQoDB3OOoN
 LOpCfY+UDzUd7vZck4zE2mJ6zyVn5BPuBO57l/7SCbNbxHukYn6NXPXl6a5Ghic69wPM
 NskgT2R7/pR+64ggx6vJ7c0q09hxHp/jofkOwGAVzzwHdC7fObJyzupRTNtQ87pjDWe5
 P1/g==
X-Gm-Message-State: AB4q+uH2LehW3yHKURcK/uyL/fwrsJJ7z+UfT6cv/lw+cGdsRsgqmsOm
 6ilLM0bwRJrb6G3Yb2m9blbCD1stX4QBvrLquUvXEpMp0kYSo5uKUQwjnLd0IVkRNK8=
X-Gm-Gg: AZFdTZd1ij/gRCheoxQvteUMn50xw5VjSPLy1yPZutXLO7A9ImLMCYGUIq/0qxbxzuy
 EJnaB3HHIF6+hjZgUdnYs4p0iI+Qj1qYDRuhmyI5bTeS0Ch0QxhuKVGVc8O0h2vFKmFX0/1CxzZ
 AAy9WvNNDopJBJDdnxEGTCORbOJeFnf5JApaaNyl2Z4sKL9aAWcO56Q3svvh49rsOuibnk9bfoz
 hZbljRqgLQ3LddWxI6Z8+ZK9+lOvTgQMsh9UAAFF96zRCYWoi4fte5IWlUKP5D2cIyNsYmEMw5j
 cNF8MHIYsSstmRVbI5xjMYMLPsxvedXy4ccF+Q09xk9PWfaL1tE1P+NyeIGnys3vcTep3mWvGV0
 YNlA3fRhA/GxKxzERbd27Oipb4DbAZrIk4sVbt65QQM/jj1g6cCpaDa3Uo9LyWoTjQIWLSvlobc
 pVXZ/UblTsSyL5wOrGS+b0mLtwV5J/S9TY8RANZbI/EGuO1supqW4xvR+K51L3EYajWeciBeO+Z
 lF2B/d0syDgctXFZOzjc03w/Y6gqrwwd6UN4/DGrxvoavV0oV+zXdWDad2MavF/DtRug1jY+PHM
 99KX0glcoRJB4smPja8L3tPydUQEUpE3Nw/DmiUvk5ffaEcMik8=
X-Received: by 2002:a05:6000:1788:b0:4aa:e105:381a with SMTP id
 ffacd0b85a97d-4e04ce7d0bfmr11280904f8f.51.1796910030013; 
 Thu, 10 Dec 2026 05:40:30 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029006aa2sm13409243f8f.37.2026.12.10.05.40.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 05:40:29 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 10 Dec 2026 14:40:04 +0100
Subject: [PATCH 4/4] patman: remove the modules left for buildman
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-remove-patman-v1-4-d1be3b14b16d@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796910025; l=81856;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=Z6uipz8QebN97t+3UWpAhAXlblxptmvKhuqJcx7KSOY=;
 b=9+1CLZSs1gNP8omUS1RsNpSTIgbuHMQHDY837glKk+73kUDQNMtppz75vIji0qx1XXMOlymAx
 god0GqM2TBUApf9O9ebDLDbDI3qTC+PA+wRIzQzTtpMKuRxgYJrEjx3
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
	SPF_PASS,T_PDS_OTHER_BAD_TLD,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nothing uses them any more. Keep the stub that points users to
patch-manager.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 scripts/pylint.base            |  16 -
 tools/binman/main.py           |   3 +-
 tools/buildman/main.py         |   2 +-
 tools/dtoc/main.py             |   2 +-
 tools/dtoc/test_fdt.py         |   2 +-
 tools/patman/__init__.py       |   5 -
 tools/patman/commit.py         | 114 -----
 tools/patman/get_maintainer.py |  64 ---
 tools/patman/patchstream.py    | 922 -----------------------------------------
 tools/patman/series.py         | 487 ----------------------
 tools/patman/settings.py       | 444 --------------------
 11 files changed, 4 insertions(+), 2057 deletions(-)

diff --git a/scripts/pylint.base b/scripts/pylint.base
index a0a473b6d998..19061869c1f0 100644
--- a/scripts/pylint.base
+++ b/scripts/pylint.base
@@ -280,23 +280,7 @@ tools_endian-swap 9.29
 tools_expo 9.72
 tools_key2dtsi 7.14
 tools_microcode-tool 6.55
-tools_patman___init__ 0.00
 tools_patman___main__ 9.44
-tools_patman_checkpatch 8.90
-tools_patman_cmdline 10.00
-tools_patman_commit 6.43
-tools_patman_control 8.29
-tools_patman_func_test 9.02
-tools_patman_get_maintainer 7.50
-tools_patman_gitutil 7.37
-tools_patman_patchstream 9.21
-tools_patman_project 7.78
-tools_patman_series 7.54
-tools_patman_settings 7.94
-tools_patman_setup 5.00
-tools_patman_status 8.52
-tools_patman_test_checkpatch 8.51
-tools_patman_test_settings 8.78
 tools_qconfig 9.79
 tools_rmboard 8.06
 tools_u_bootlib___init__.py 0.00
diff --git a/tools/binman/main.py b/tools/binman/main.py
index 380419b25bd3..8e53e744685c 100755
--- a/tools/binman/main.py
+++ b/tools/binman/main.py
@@ -96,8 +96,7 @@ def RunTestCoverage(toolpath, build_dir, args):
             extra_args += ' --toolpath %s' % path
 
     test_util.run_test_coverage('tools/binman/binman', None,
-            ['*test*', '*main.py', 'tools/patman/*', 'tools/dtoc/*',
-             'tools/u_boot_pylib/*'],
+            ['*test*', '*main.py', 'tools/dtoc/*', 'tools/u_boot_pylib/*'],
             build_dir, all_set, extra_args or None, args=args)
 
 def RunBinman(args):
diff --git a/tools/buildman/main.py b/tools/buildman/main.py
index 16b812391e20..93162635bab7 100755
--- a/tools/buildman/main.py
+++ b/tools/buildman/main.py
@@ -58,7 +58,7 @@ def run_test_coverage():
     """Run the tests and check that we get 100% coverage"""
     test_util.run_test_coverage(
         'tools/buildman/buildman', None,
-        ['tools/patman/*.py', 'tools/u_boot_pylib/*', '*test_fdt.py',
+        ['tools/u_boot_pylib/*', '*test_fdt.py',
          'tools/buildman/kconfiglib.py', 'tools/buildman/*test*.py',
          'tools/buildman/main.py'],
         '/tmp/b', single_thread='-T1')
diff --git a/tools/dtoc/main.py b/tools/dtoc/main.py
index eec884d63365..b64d33ba8a95 100755
--- a/tools/dtoc/main.py
+++ b/tools/dtoc/main.py
@@ -70,7 +70,7 @@ def RunTestCoverage(build_dir):
     """Run the tests and check that we get 100% coverage"""
     sys.argv = [sys.argv[0]]
     test_util.run_test_coverage('tools/dtoc/dtoc', '/main.py',
-            ['tools/patman/*.py', 'tools/u_boot_pylib/*','*/fdt*', '*test*'],
+            ['tools/u_boot_pylib/*','*/fdt*', '*test*'],
             build_dir)
 
 
diff --git a/tools/dtoc/test_fdt.py b/tools/dtoc/test_fdt.py
index 7227ad30750f..c89c9c9a51e2 100755
--- a/tools/dtoc/test_fdt.py
+++ b/tools/dtoc/test_fdt.py
@@ -1124,7 +1124,7 @@ def run_test_coverage(build_dir):
         build_dir (str): Directory containing the build output
     """
     test_util.run_test_coverage('tools/dtoc/test_fdt.py', None,
-            ['tools/patman/*.py', 'tools/u_boot_pylib/*', '*test_fdt.py'],
+            ['tools/u_boot_pylib/*', '*test_fdt.py'],
             build_dir)
 
 
diff --git a/tools/patman/__init__.py b/tools/patman/__init__.py
deleted file mode 100644
index bfe0f1fe946e..000000000000
--- a/tools/patman/__init__.py
+++ /dev/null
@@ -1,5 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0+
-
-__all__ = [
-    'commit', 'get_maintainer', 'patchstream', 'series', 'settings',
-]
diff --git a/tools/patman/commit.py b/tools/patman/commit.py
deleted file mode 100644
index ce37a3d95eb9..000000000000
--- a/tools/patman/commit.py
+++ /dev/null
@@ -1,114 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0+
-# Copyright (c) 2011 The Chromium OS Authors.
-#
-
-import collections
-import re
-
-# Separates a tag: at the beginning of the subject from the rest of it
-re_subject_tag = re.compile(r'([^:\s]*):\s*(.*)')
-
-class Commit:
-    """Holds information about a single commit/patch in the series.
-
-    Args:
-        hash: Commit hash (as a string)
-
-    Variables:
-        hash: Commit hash
-        subject: Subject line
-        tags: List of maintainer tag strings
-        changes: Dict containing a list of changes (single line strings).
-            The dict is indexed by change version (an integer)
-        cc_list: List of people to aliases/emails to cc on this commit
-        notes: List of lines in the commit (not series) notes
-        change_id: the Change-Id: tag that was stripped from this commit
-            and can be used to generate the Message-Id.
-        rtags: Response tags (e.g. Reviewed-by) collected by the commit, dict:
-            key: rtag type (e.g. 'Reviewed-by')
-            value: Set of people who gave that rtag, each a name/email string
-        warn: List of warnings for this commit, each a str
-        patch (str): Filename of the patch file for this commit
-        future (concurrent.futures.Future): Future object for processing this
-            commit, or None
-    """
-    def __init__(self, hash):
-        self.hash = hash
-        self.subject = ''
-        self.tags = []
-        self.changes = {}
-        self.cc_list = []
-        self.signoff_set = set()
-        self.notes = []
-        self.change_id = None
-        self.rtags = collections.defaultdict(set)
-        self.warn = []
-        self.patch = ''
-        self.future = None
-
-    def __str__(self):
-        return self.subject
-
-    def add_change(self, version, info):
-        """Add a new change line to the change list for a version.
-
-        Args:
-            version: Patch set version (integer: 1, 2, 3)
-            info: Description of change in this version
-        """
-        if not self.changes.get(version):
-            self.changes[version] = []
-        self.changes[version].append(info)
-
-    def check_tags(self):
-        """Create a list of subject tags in the commit
-
-        Subject tags look like this:
-
-            propounder: fort: Change the widget to propound correctly
-
-        Here the tags are propounder and fort. Multiple tags are supported.
-        The list is updated in self.tag.
-
-        Returns:
-            None if ok, else the name of a tag with no email alias
-        """
-        str = self.subject
-        m = True
-        while m:
-            m = re_subject_tag.match(str)
-            if m:
-                tag = m.group(1)
-                self.tags.append(tag)
-                str = m.group(2)
-        return None
-
-    def add_cc(self, cc_list):
-        """Add a list of people to Cc when we send this patch.
-
-        Args:
-            cc_list:    List of aliases or email addresses
-        """
-        self.cc_list += cc_list
-
-    def check_duplicate_signoff(self, signoff):
-        """Check a list of signoffs we have send for this patch
-
-        Args:
-            signoff:    Signoff line
-        Returns:
-            True if this signoff is new, False if we have already seen it.
-        """
-        if signoff in self.signoff_set:
-          return False
-        self.signoff_set.add(signoff)
-        return True
-
-    def add_rtag(self, rtag_type, who):
-        """Add a response tag to a commit
-
-        Args:
-            key: rtag type (e.g. 'Reviewed-by')
-            who: Person who gave that rtag, e.g. 'Fred Bloggs <fred@bloggs.org>'
-        """
-        self.rtags[rtag_type].add(who)
diff --git a/tools/patman/get_maintainer.py b/tools/patman/get_maintainer.py
deleted file mode 100644
index 1c8fa726573e..000000000000
--- a/tools/patman/get_maintainer.py
+++ /dev/null
@@ -1,64 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0+
-# Copyright (c) 2012 The Chromium OS Authors.
-# Copyright (c) 2022 Maxim Cournoyer <maxim.cournoyer@savoirfairelinux.com>
-#
-
-import os
-import shlex
-import shutil
-
-from u_boot_pylib import command
-from u_boot_pylib import gitutil
-
-
-def find_get_maintainer(script_file_name):
-    """Try to find where `script_file_name` is.
-
-    It searches in PATH and falls back to a path relative to the top
-    of the current git repository.
-    """
-    get_maintainer = shutil.which(script_file_name)
-    if get_maintainer:
-        return get_maintainer
-
-    git_relative_script = os.path.join(gitutil.get_top_level() or '',
-                                       script_file_name)
-    if os.path.exists(git_relative_script):
-        return git_relative_script
-
-
-def get_maintainer(script_file_name, fname, verbose=False):
-    """Run `script_file_name` on a file.
-
-    `script_file_name` should be a get_maintainer.pl-like script that
-    takes a patch file name as an input and return the email addresses
-    of the associated maintainers to standard output, one per line.
-
-    If `script_file_name` does not exist we fail silently.
-
-    Args:
-        script_file_name: The file name of the get_maintainer.pl script
-            (or compatible).
-        fname: File name of the patch to process with get_maintainer.pl.
-
-    Returns:
-        A list of email addresses to CC to.
-    """
-    # Expand `script_file_name` into a file name and its arguments, if
-    # any.
-    get_maintainer = None
-    arguments = None
-    if script_file_name:
-        cmd_args = shlex.split(script_file_name)
-        file_name = cmd_args[0]
-        arguments = cmd_args[1:]
-
-        get_maintainer = find_get_maintainer(file_name)
-    if not get_maintainer:
-        if verbose:
-            print("WARNING: Couldn't find get_maintainer.pl")
-        return []
-
-    stdout = command.output(get_maintainer, *arguments, fname)
-    lines = stdout.splitlines()
-    return [x.replace('"', '') for x in lines]
diff --git a/tools/patman/patchstream.py b/tools/patman/patchstream.py
deleted file mode 100644
index 45040877f8ca..000000000000
--- a/tools/patman/patchstream.py
+++ /dev/null
@@ -1,922 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0+
-# Copyright (c) 2011 The Chromium OS Authors.
-#
-
-"""Handles parsing a stream of commits/emails from 'git log' or other source"""
-
-import collections
-import datetime
-import io
-import math
-import os
-import re
-import queue
-import shutil
-import tempfile
-
-from patman import commit
-from patman.series import Series
-from u_boot_pylib import command
-from u_boot_pylib import gitutil
-
-# Tags that we detect and remove
-RE_REMOVE = re.compile(r'^BUG=|^TEST=|^BRANCH=|^Review URL:'
-                       r'|Reviewed-on:|Commit-\w*:')
-
-# Lines which are allowed after a TEST= line
-RE_ALLOWED_AFTER_TEST = re.compile('^Signed-off-by:')
-
-# Signoffs
-RE_SIGNOFF = re.compile('^Signed-off-by: *(.*)')
-
-# Cover letter tag
-RE_COVER = re.compile('^Cover-([a-z-]*): *(.*)')
-
-# Patch series tag
-RE_SERIES_TAG = re.compile('^Series-([a-z-]*): *(.*)')
-
-# Change-Id will be used to generate the Message-Id and then be stripped
-RE_CHANGE_ID = re.compile('^Change-Id: *(.*)')
-
-# Commit series tag
-RE_COMMIT_TAG = re.compile('^Commit-([a-z-]*): *(.*)')
-
-# Commit tags that we want to collect and keep
-RE_TAG = re.compile('^(Tested-by|Acked-by|Reviewed-by|Patch-cc|Fixes): (.*)')
-
-# The start of a new commit in the git log
-RE_COMMIT = re.compile('^commit ([0-9a-f]*)$')
-
-# We detect these since checkpatch doesn't always do it
-RE_SPACE_BEFORE_TAB = re.compile(r'^[+].* \t')
-
-# Match indented lines for changes
-RE_LEADING_WHITESPACE = re.compile(r'^\s')
-
-# Detect a 'diff' line
-RE_DIFF = re.compile(r'^>.*diff --git a/(.*) b/(.*)$')
-
-# Detect a context line, like '> @@ -153,8 +153,13 @@ CheckPatch
-RE_LINE = re.compile(r'>.*@@ \-(\d+),\d+ \+(\d+),\d+ @@ *(.*)')
-
-# Detect line with invalid TAG
-RE_INV_TAG = re.compile('^Serie-([a-z-]*): *(.*)')
-
-# States we can be in - can we use range() and still have comments?
-STATE_MSG_HEADER = 0        # Still in the message header
-STATE_PATCH_SUBJECT = 1     # In patch subject (first line of log for a commit)
-STATE_PATCH_HEADER = 2      # In patch header (after the subject)
-STATE_DIFFS = 3             # In the diff part (past --- line)
-
-
-class PatchStream:
-    """Class for detecting/injecting tags in a patch or series of patches
-
-    We support processing the output of 'git log' to read out the tags we
-    are interested in. We can also process a patch file in order to remove
-    unwanted tags or inject additional ones. These correspond to the two
-    phases of processing.
-
-    Args:
-        keep_change_id (bool): Keep the Change-Id tag
-        insert_base_commit (bool): True to add the base commit to the end
-    """
-    def __init__(self, series, is_log=False, keep_change_id=False,
-                 insert_base_commit=False):
-        self.skip_blank = False          # True to skip a single blank line
-        self.found_test = False          # Found a TEST= line
-        self.lines_after_test = 0        # Number of lines found after TEST=
-        self.linenum = 1                 # Output line number we are up to
-        self.in_section = None           # Name of start...END section we are in
-        self.notes = []                  # Series notes
-        self.section = []                # The current section...END section
-        self.series = series             # Info about the patch series
-        self.is_log = is_log             # True if indent like git log
-        self.keep_change_id = keep_change_id  # True to keep Change-Id tags
-        self.in_change = None            # Name of the change list we are in
-        self.change_version = 0          # Non-zero if we are in a change list
-        self.change_lines = []           # Lines of the current change
-        self.blank_count = 0             # Number of blank lines stored up
-        self.state = STATE_MSG_HEADER    # What state are we in?
-        self.commit = None               # Current commit
-        # List of unquoted test blocks, each a list of str lines
-        self.snippets = []
-        self.cur_diff = None             # Last 'diff' line seen (str)
-        self.cur_line = None             # Last context (@@) line seen (str)
-        self.recent_diff = None          # 'diff' line for current snippet (str)
-        self.recent_line = None          # '@@' line for current snippet (str)
-        self.recent_quoted = collections.deque([], 5)
-        self.recent_unquoted = queue.Queue()
-        self.was_quoted = None
-        self.insert_base_commit = insert_base_commit
-        self.lines = []                  # All lines in a commit message
-        self.msg = None                  # Full commit message including subject
-
-    @staticmethod
-    def process_text(text, is_comment=False):
-        """Process some text through this class using a default Commit/Series
-
-        Args:
-            text (str): Text to parse
-            is_comment (bool): True if this is a comment rather than a patch.
-                If True, PatchStream doesn't expect a patch subject at the
-                start, but jumps straight into the body
-
-        Returns:
-            PatchStream: object with results
-        """
-        pstrm = PatchStream(Series())
-        pstrm.commit = commit.Commit(None)
-        infd = io.StringIO(text)
-        outfd = io.StringIO()
-        if is_comment:
-            pstrm.state = STATE_PATCH_HEADER
-        pstrm.process_stream(infd, outfd)
-        return pstrm
-
-    def _add_warn(self, warn):
-        """Add a new warning to report to the user about the current commit
-
-        The new warning is added to the current commit if not already present.
-
-        Args:
-            warn (str): Warning to report
-
-        Raises:
-            ValueError: Warning is generated with no commit associated
-        """
-        if not self.commit:
-            print('Warning outside commit: %s' % warn)
-        elif warn not in self.commit.warn:
-            self.commit.warn.append(warn)
-
-    def _add_to_series(self, line, name, value):
-        """Add a new Series-xxx tag.
-
-        When a Series-xxx tag is detected, we come here to record it, if we
-        are scanning a 'git log'.
-
-        Args:
-            line (str): Source line containing tag (useful for debug/error
-                messages)
-            name (str): Tag name (part after 'Series-')
-            value (str): Tag value (part after 'Series-xxx: ')
-        """
-        if name == 'notes':
-            self.in_section = name
-            self.skip_blank = False
-        if self.is_log:
-            warn = self.series.AddTag(self.commit, line, name, value)
-            if warn:
-                self.commit.warn.append(warn)
-
-    def _add_to_commit(self, name):
-        """Add a new Commit-xxx tag.
-
-        When a Commit-xxx tag is detected, we come here to record it.
-
-        Args:
-            name (str): Tag name (part after 'Commit-')
-        """
-        if name == 'notes':
-            self.in_section = 'commit-' + name
-            self.skip_blank = False
-
-    def _add_commit_rtag(self, rtag_type, who):
-        """Add a response tag to the current commit
-
-        Args:
-            rtag_type (str): rtag type (e.g. 'Reviewed-by')
-            who (str): Person who gave that rtag, e.g.
-                 'Fred Bloggs <fred@bloggs.org>'
-        """
-        self.commit.add_rtag(rtag_type, who)
-
-    def _close_commit(self, skip_last_line):
-        """Save the current commit into our commit list, and reset our state
-
-        Args:
-            skip_last_line (bool): True to omit the final line of self.lines
-                when building the commit message. This is normally the blank
-                line between two commits, except at the end of the log, where
-                there is no blank line
-        """
-        if self.commit and self.is_log:
-            # Skip the blank line before the subject
-            lines = self.lines[:-1] if skip_last_line else self.lines
-            self.commit.msg = '\n'.join(lines[1:]) + '\n'
-            self.series.AddCommit(self.commit)
-            self.commit = None
-            self.lines = []
-        # If 'END' is missing in a 'Cover-letter' section, and that section
-        # happens to show up at the very end of the commit message, this is
-        # the chance for us to fix it up.
-        if self.in_section == 'cover' and self.is_log:
-            self.series.cover = self.section
-            self.in_section = None
-            self.skip_blank = True
-            self.section = []
-
-        self.cur_diff = None
-        self.recent_diff = None
-        self.recent_line = None
-
-    def _parse_version(self, value, line):
-        """Parse a version from a *-changes tag
-
-        Args:
-            value (str): Tag value (part after 'xxx-changes: '
-            line (str): Source line containing tag
-
-        Returns:
-            int: The version as an integer
-
-        Raises:
-            ValueError: the value cannot be converted
-        """
-        try:
-            return int(value)
-        except ValueError:
-            raise ValueError("%s: Cannot decode version info '%s'" %
-                             (self.commit.hash, line))
-
-    def _finalise_change(self):
-        """_finalise a (multi-line) change and add it to the series or commit"""
-        if not self.change_lines:
-            return
-        change = '\n'.join(self.change_lines)
-
-        if self.in_change == 'Series':
-            self.series.AddChange(self.change_version, self.commit, change)
-        elif self.in_change == 'Cover':
-            self.series.AddChange(self.change_version, None, change)
-        elif self.in_change == 'Commit':
-            self.commit.add_change(self.change_version, change)
-        self.change_lines = []
-
-    def _finalise_snippet(self):
-        """Finish off a snippet and add it to the list
-
-        This is called when we get to the end of a snippet, i.e. the we enter
-        the next block of quoted text:
-
-            This is a comment from someone.
-
-            Something else
-
-            > Now we have some code          <----- end of snippet
-            > more code
-
-            Now a comment about the above code
-
-        This adds the snippet to our list
-        """
-        quoted_lines = []
-        while self.recent_quoted:
-            quoted_lines.append(self.recent_quoted.popleft())
-        unquoted_lines = []
-        valid = False
-        while not self.recent_unquoted.empty():
-            text = self.recent_unquoted.get()
-            if not (text.startswith('On ') and text.endswith('wrote:')):
-                unquoted_lines.append(text)
-            if text:
-                valid = True
-        if valid:
-            lines = []
-            if self.recent_diff:
-                lines.append('> File: %s' % self.recent_diff)
-            if self.recent_line:
-                out = '> Line: %s / %s' % self.recent_line[:2]
-                if self.recent_line[2]:
-                    out += ': %s' % self.recent_line[2]
-                lines.append(out)
-            lines += quoted_lines + unquoted_lines
-            if lines:
-                self.snippets.append(lines)
-
-    def process_line(self, line):
-        """Process a single line of a patch file or commit log
-
-        This process a line and returns a list of lines to output. The list
-        may be empty or may contain multiple output lines.
-
-        This is where all the complicated logic is located. The class's
-        state is used to move between different states and detect things
-        properly.
-
-        We can be in one of two modes:
-            self.is_log == True: This is 'git log' mode, where most output is
-                indented by 4 characters and we are scanning for tags
-
-            self.is_log == False: This is 'patch' mode, where we already have
-                all the tags, and are processing patches to remove junk we
-                don't want, and add things we think are required.
-
-        Args:
-            line (str): text line to process
-
-        Returns:
-            list: list of output lines, or [] if nothing should be output
-
-        Raises:
-            ValueError: a fatal error occurred while parsing, e.g. an END
-                without a starting tag, or two commits with two change IDs
-        """
-        # Initially we have no output. Prepare the input line string
-        out = []
-        line = line.rstrip('\n')
-
-        commit_match = RE_COMMIT.match(line) if self.is_log else None
-
-        if self.is_log:
-            if line[:4] == '    ':
-                line = line[4:]
-
-        # Handle state transition and skipping blank lines
-        series_tag_match = RE_SERIES_TAG.match(line)
-        change_id_match = RE_CHANGE_ID.match(line)
-        commit_tag_match = RE_COMMIT_TAG.match(line)
-        cover_match = RE_COVER.match(line)
-        signoff_match = RE_SIGNOFF.match(line)
-        leading_whitespace_match = RE_LEADING_WHITESPACE.match(line)
-        diff_match = RE_DIFF.match(line)
-        line_match = RE_LINE.match(line)
-        invalid_match = RE_INV_TAG.match(line)
-        tag_match = None
-        if self.state == STATE_PATCH_HEADER:
-            tag_match = RE_TAG.match(line)
-        is_blank = not line.strip()
-        if is_blank:
-            if (self.state == STATE_MSG_HEADER
-                    or self.state == STATE_PATCH_SUBJECT):
-                self.state += 1
-
-            # We don't have a subject in the text stream of patch files
-            # It has its own line with a Subject: tag
-            if not self.is_log and self.state == STATE_PATCH_SUBJECT:
-                self.state += 1
-        elif commit_match:
-            self.state = STATE_MSG_HEADER
-        if self.state != STATE_MSG_HEADER:
-            self.lines.append(line)
-
-        # If a tag is detected, or a new commit starts
-        if series_tag_match or commit_tag_match or change_id_match or \
-           cover_match or signoff_match or self.state == STATE_MSG_HEADER:
-            # but we are already in a section, this means 'END' is missing
-            # for that section, fix it up.
-            if self.in_section:
-                self._add_warn("Missing 'END' in section '%s'" % self.in_section)
-                if self.in_section == 'cover':
-                    self.series.cover = self.section
-                elif self.in_section == 'notes':
-                    if self.is_log:
-                        self.series.notes += self.section
-                elif self.in_section == 'commit-notes':
-                    if self.is_log:
-                        self.commit.notes += self.section
-                else:
-                    # This should not happen
-                    raise ValueError("Unknown section '%s'" % self.in_section)
-                self.in_section = None
-                self.skip_blank = True
-                self.section = []
-            # but we are already in a change list, that means a blank line
-            # is missing, fix it up.
-            if self.in_change:
-                self._add_warn("Missing 'blank line' in section '%s-changes'" %
-                               self.in_change)
-                self._finalise_change()
-                self.in_change = None
-                self.change_version = 0
-
-        # If we are in a section, keep collecting lines until we see END
-        if self.in_section:
-            if line == 'END':
-                if self.in_section == 'cover':
-                    self.series.cover = self.section
-                elif self.in_section == 'notes':
-                    if self.is_log:
-                        self.series.notes += self.section
-                elif self.in_section == 'commit-notes':
-                    if self.is_log:
-                        self.commit.notes += self.section
-                else:
-                    # This should not happen
-                    raise ValueError("Unknown section '%s'" % self.in_section)
-                self.in_section = None
-                self.skip_blank = True
-                self.section = []
-            else:
-                self.section.append(line)
-
-        # If we are not in a section, it is an unexpected END
-        elif line == 'END':
-            raise ValueError("'END' wihout section")
-
-        # Detect the commit subject
-        elif not is_blank and self.state == STATE_PATCH_SUBJECT:
-            self.commit.subject = line
-
-        # Detect the tags we want to remove, and skip blank lines
-        elif RE_REMOVE.match(line) and not commit_tag_match:
-            self.skip_blank = True
-
-            # TEST= should be the last thing in the commit, so remove
-            # everything after it
-            if line.startswith('TEST='):
-                self.found_test = True
-        elif self.skip_blank and is_blank:
-            self.skip_blank = False
-
-        # Detect Cover-xxx tags
-        elif cover_match:
-            name = cover_match.group(1)
-            value = cover_match.group(2)
-            if name == 'letter':
-                self.in_section = 'cover'
-                self.skip_blank = False
-            elif name == 'letter-cc':
-                self._add_to_series(line, 'cover-cc', value)
-            elif name == 'changes':
-                self.in_change = 'Cover'
-                self.change_version = self._parse_version(value, line)
-
-        # If we are in a change list, key collected lines until a blank one
-        elif self.in_change:
-            if is_blank:
-                # Blank line ends this change list
-                self._finalise_change()
-                self.in_change = None
-                self.change_version = 0
-            elif line == '---':
-                self._finalise_change()
-                self.in_change = None
-                self.change_version = 0
-                out = self.process_line(line)
-            elif self.is_log:
-                if not leading_whitespace_match:
-                    self._finalise_change()
-                self.change_lines.append(line)
-            self.skip_blank = False
-
-        # Detect Series-xxx tags
-        elif series_tag_match:
-            name = series_tag_match.group(1)
-            value = series_tag_match.group(2)
-            if name == 'changes':
-                # value is the version number: e.g. 1, or 2
-                self.in_change = 'Series'
-                self.change_version = self._parse_version(value, line)
-            else:
-                self._add_to_series(line, name, value)
-                self.skip_blank = True
-
-        # Detect Change-Id tags
-        elif change_id_match:
-            if self.keep_change_id:
-                out = [line]
-            value = change_id_match.group(1)
-            if self.is_log:
-                if self.commit.change_id:
-                    raise ValueError(
-                        "%s: Two Change-Ids: '%s' vs. '%s'" %
-                        (self.commit.hash, self.commit.change_id, value))
-                self.commit.change_id = value
-            self.skip_blank = True
-
-        # Detect Commit-xxx tags
-        elif commit_tag_match:
-            name = commit_tag_match.group(1)
-            value = commit_tag_match.group(2)
-            if name == 'notes':
-                self._add_to_commit(name)
-                self.skip_blank = True
-            elif name == 'changes':
-                self.in_change = 'Commit'
-                self.change_version = self._parse_version(value, line)
-            elif name == 'cc':
-                self.commit.add_cc(value.split(','))
-            elif name == 'added-in':
-                version = self._parse_version(value, line)
-                self.commit.add_change(version, '- New')
-                self.series.AddChange(version, None, '- %s' %
-                                      self.commit.subject)
-            else:
-                self._add_warn('Line %d: Ignoring Commit-%s' %
-                               (self.linenum, name))
-
-        # Detect invalid tags
-        elif invalid_match:
-            raise ValueError("Line %d: Invalid tag = '%s'" %
-                (self.linenum, line))
-
-        # Detect the start of a new commit
-        elif commit_match:
-            self._close_commit(True)
-            self.commit = commit.Commit(commit_match.group(1))
-
-        # Detect tags in the commit message
-        elif tag_match:
-            rtag_type, who = tag_match.groups()
-            self._add_commit_rtag(rtag_type, who)
-            # Remove Tested-by self, since few will take much notice
-            if (rtag_type == 'Tested-by' and
-                    who.find(os.getenv('USER') + '@') != -1):
-                self._add_warn("Ignoring '%s'" % line)
-            elif rtag_type == 'Patch-cc':
-                self.commit.add_cc(who.split(','))
-            else:
-                out = [line]
-
-        # Suppress duplicate signoffs
-        elif signoff_match:
-            if (self.is_log or not self.commit or
-                    self.commit.check_duplicate_signoff(signoff_match.group(1))):
-                out = [line]
-
-        # Well that means this is an ordinary line
-        else:
-            # Look for space before tab
-            mat = RE_SPACE_BEFORE_TAB.match(line)
-            if mat:
-                self._add_warn('Line %d/%d has space before tab' %
-                               (self.linenum, mat.start()))
-
-            # OK, we have a valid non-blank line
-            out = [line]
-            self.linenum += 1
-            self.skip_blank = False
-
-            if diff_match:
-                self.cur_diff = diff_match.group(1)
-
-            # If this is quoted, keep recent lines
-            if not diff_match and self.linenum > 1 and line:
-                if line.startswith('>'):
-                    if not self.was_quoted:
-                        self._finalise_snippet()
-                        self.recent_line = None
-                    if not line_match:
-                        self.recent_quoted.append(line)
-                    self.was_quoted = True
-                    self.recent_diff = self.cur_diff
-                else:
-                    self.recent_unquoted.put(line)
-                    self.was_quoted = False
-
-            if line_match:
-                self.recent_line = line_match.groups()
-
-            if self.state == STATE_DIFFS:
-                pass
-
-            # If this is the start of the diffs section, emit our tags and
-            # change log
-            elif line == '---':
-                self.state = STATE_DIFFS
-
-                # Output the tags (signoff first), then change list
-                out = []
-                log = self.series.MakeChangeLog(self.commit)
-                out += [line]
-                if self.commit:
-                    out += self.commit.notes
-                out += [''] + log
-            elif self.found_test:
-                if not RE_ALLOWED_AFTER_TEST.match(line):
-                    self.lines_after_test += 1
-
-        return out
-
-    def finalise(self):
-        """Close out processing of this patch stream"""
-        self._finalise_snippet()
-        self._finalise_change()
-        self._close_commit(False)
-        if self.lines_after_test:
-            self._add_warn('Found %d lines after TEST=' % self.lines_after_test)
-
-    def _write_message_id(self, outfd):
-        """Write the Message-Id into the output.
-
-        This is based on the Change-Id in the original patch, the version,
-        and the prefix.
-
-        Args:
-            outfd (io.IOBase): Output stream file object
-        """
-        if not self.commit.change_id:
-            return
-
-        # If the count is -1 we're testing, so use a fixed time
-        if self.commit.count == -1:
-            time_now = datetime.datetime(1999, 12, 31, 23, 59, 59)
-        else:
-            time_now = datetime.datetime.now()
-
-        # In theory there is email.utils.make_msgid() which would be nice
-        # to use, but it already produces something way too long and thus
-        # will produce ugly commit lines if someone throws this into
-        # a "Link:" tag in the final commit.  So (sigh) roll our own.
-
-        # Start with the time; presumably we wouldn't send the same series
-        # with the same Change-Id at the exact same second.
-        parts = [time_now.strftime("%Y%m%d%H%M%S")]
-
-        # These seem like they would be nice to include.
-        if 'prefix' in self.series:
-            parts.append(self.series['prefix'])
-        if 'postfix' in self.series:
-            parts.append(self.series['postfix'])
-        if 'version' in self.series:
-            parts.append("v%s" % self.series['version'])
-
-        parts.append(str(self.commit.count + 1))
-
-        # The Change-Id must be last, right before the @
-        parts.append(self.commit.change_id)
-
-        # Join parts together with "." and write it out.
-        outfd.write('Message-Id: <%s@changeid>\n' % '.'.join(parts))
-
-    def process_stream(self, infd, outfd):
-        """Copy a stream from infd to outfd, filtering out unwanting things.
-
-        This is used to process patch files one at a time.
-
-        Args:
-            infd (io.IOBase): Input stream file object
-            outfd (io.IOBase): Output stream file object
-        """
-        # Extract the filename from each diff, for nice warnings
-        fname = None
-        last_fname = None
-        re_fname = re.compile('diff --git a/(.*) b/.*')
-
-        self._write_message_id(outfd)
-
-        while True:
-            line = infd.readline()
-            if not line:
-                break
-            out = self.process_line(line)
-
-            # Try to detect blank lines at EOF
-            for line in out:
-                match = re_fname.match(line)
-                if match:
-                    last_fname = fname
-                    fname = match.group(1)
-                if line == '+':
-                    self.blank_count += 1
-                else:
-                    if self.blank_count and (line == '-- ' or match):
-                        self._add_warn("Found possible blank line(s) at end of file '%s'" %
-                                       last_fname)
-                    outfd.write('+\n' * self.blank_count)
-                    outfd.write(line + '\n')
-                    self.blank_count = 0
-        self.finalise()
-        if self.insert_base_commit:
-            if self.series.base_commit:
-                print(f'base-commit: {self.series.base_commit.hash}',
-                      file=outfd)
-            if self.series.branch:
-                print(f'branch: {self.series.branch}', file=outfd)
-
-
-def insert_tags(msg, tags_to_emit):
-    """Add extra tags to a commit message
-
-    The tags are added after an existing block of tags if found, otherwise at
-    the end.
-
-    Args:
-        msg (str): Commit message
-        tags_to_emit (list): List of tags to emit, each a str
-
-    Returns:
-        (str) new message
-    """
-    out = []
-    done = False
-    emit_tags = False
-    emit_blank = False
-    for line in msg.splitlines():
-        if not done:
-            signoff_match = RE_SIGNOFF.match(line)
-            tag_match = RE_TAG.match(line)
-            if tag_match or signoff_match:
-                emit_tags = True
-            if emit_tags and not tag_match and not signoff_match:
-                out += tags_to_emit
-                emit_tags = False
-                done = True
-            emit_blank = not (signoff_match or tag_match)
-        else:
-            emit_blank = line
-        out.append(line)
-    if not done:
-        if emit_blank:
-            out.append('')
-        out += tags_to_emit
-    return '\n'.join(out)
-
-def get_list(commit_range, git_dir=None, count=None):
-    """Get a log of a list of comments
-
-    This returns the output of 'git log' for the selected commits
-
-    Args:
-        commit_range (str): Range of commits to count (e.g. 'HEAD..base')
-        git_dir (str): Path to git repositiory (None to use default)
-        count (int): Number of commits to list, or None for no limit
-
-    Returns
-        str: String containing the contents of the git log
-    """
-    params = gitutil.log_cmd(commit_range, reverse=True, count=count,
-                            git_dir=git_dir)
-    return command.run_one(*params, capture=True).stdout
-
-def get_metadata_for_list(commit_range, git_dir=None, count=None,
-                          series=None, allow_overwrite=False):
-    """Reads out patch series metadata from the commits
-
-    This does a 'git log' on the relevant commits and pulls out the tags we
-    are interested in.
-
-    Args:
-        commit_range (str): Range of commits to count (e.g. 'HEAD..base')
-        git_dir (str): Path to git repositiory (None to use default)
-        count (int): Number of commits to list, or None for no limit
-        series (Series): Object to add information into. By default a new series
-            is started.
-        allow_overwrite (bool): Allow tags to overwrite an existing tag
-
-    Returns:
-        Series: Object containing information about the commits.
-    """
-    if not series:
-        series = Series()
-    series.allow_overwrite = allow_overwrite
-    stdout = get_list(commit_range, git_dir, count)
-    pst = PatchStream(series, is_log=True)
-    for line in stdout.splitlines():
-        pst.process_line(line)
-    pst.finalise()
-    return series
-
-def get_metadata(branch, start, count, git_dir=None):
-    """Reads out patch series metadata from the commits
-
-    This does a 'git log' on the relevant commits and pulls out the tags we
-    are interested in.
-
-    Args:
-        branch (str): Branch to use (None for current branch)
-        start (int): Commit to start from: 0=branch HEAD, 1=next one, etc.
-        count (int): Number of commits to list
-
-    Returns:
-        Series: Object containing information about the commits.
-    """
-    top = f"{branch if branch else 'HEAD'}~{start}"
-    series = get_metadata_for_list(top, git_dir, count)
-    series.base_commit = commit.Commit(
-        gitutil.get_hash(f'{top}~{count}', git_dir))
-    series.branch = branch or gitutil.get_branch()
-    series.top = top
-    return series
-
-def get_metadata_for_test(text):
-    """Process metadata from a file containing a git log. Used for tests
-
-    Args:
-        text:
-
-    Returns:
-        Series: Object containing information about the commits.
-    """
-    series = Series()
-    pst = PatchStream(series, is_log=True)
-    for line in text.splitlines():
-        pst.process_line(line)
-    pst.finalise()
-    return series
-
-def fix_patch(backup_dir, fname, series, cmt, keep_change_id=False,
-              insert_base_commit=False, cwd=None):
-    """Fix up a patch file, by adding/removing as required.
-
-    We remove our tags from the patch file, insert changes lists, etc.
-    The patch file is processed in place, and overwritten.
-
-    A backup file is put into backup_dir (if not None).
-
-    Args:
-        backup_dir (str): Path to directory to use to backup the file
-        fname (str): Filename to patch file to process
-        series (Series): Series information about this patch set
-        cmt (Commit): Commit object for this patch file
-        keep_change_id (bool): Keep the Change-Id tag.
-        insert_base_commit (bool): True to add the base commit to the end
-        cwd (str): Directory containing filename, or None for current
-
-    Return:
-        list: A list of errors, each str, or [] if all ok.
-    """
-    fname = os.path.join(cwd or '', fname)
-    handle, tmpname = tempfile.mkstemp()
-    outfd = os.fdopen(handle, 'w', encoding='utf-8')
-    infd = open(fname, 'r', encoding='utf-8')
-    pst = PatchStream(series, keep_change_id=keep_change_id,
-                      insert_base_commit=insert_base_commit)
-    pst.commit = cmt
-    pst.process_stream(infd, outfd)
-    infd.close()
-    outfd.close()
-
-    # Create a backup file if required
-    if backup_dir:
-        shutil.copy(fname, os.path.join(backup_dir, os.path.basename(fname)))
-    shutil.move(tmpname, fname)
-    return cmt.warn
-
-def fix_patches(series, fnames, keep_change_id=False, insert_base_commit=False,
-                cwd=None):
-    """Fix up a list of patches identified by filenames
-
-    The patch files are processed in place, and overwritten.
-
-    Args:
-        series (Series): The Series object
-        fnames (:type: list of str): List of patch files to process
-        keep_change_id (bool): Keep the Change-Id tag.
-        insert_base_commit (bool): True to add the base commit to the end
-        cwd (str): Directory containing the patch files, or None for current
-    """
-    # Current workflow creates patches, so we shouldn't need a backup
-    backup_dir = None  #tempfile.mkdtemp('clean-patch')
-    count = 0
-    for fname in fnames:
-        cmt = series.commits[count]
-        cmt.patch = fname
-        cmt.count = count
-        result = fix_patch(backup_dir, fname, series, cmt,
-                           keep_change_id=keep_change_id,
-                           insert_base_commit=insert_base_commit, cwd=cwd)
-        if result:
-            print('%d warning%s for %s:' %
-                  (len(result), 's' if len(result) > 1 else '', fname))
-            for warn in result:
-                print('\t%s' % warn)
-            print()
-        count += 1
-    print('Cleaned %d patch%s' % (count, 'es' if count > 1 else ''))
-
-def insert_cover_letter(fname, series, count, cwd=None):
-    """Inserts a cover letter with the required info into patch 0
-
-    Args:
-        fname (str): Input / output filename of the cover letter file
-        series (Series): Series object
-        count (int): Number of patches in the series
-        cwd (str): Directory containing filename, or None for current
-    """
-    fname = os.path.join(cwd or '', fname)
-    fil = open(fname, 'r')
-    lines = fil.readlines()
-    fil.close()
-
-    fil = open(fname, 'w')
-    text = series.cover
-    prefix = series.GetPatchPrefix()
-    for line in lines:
-        if line.startswith('Subject:'):
-            # if more than 10 or 100 patches, it should say 00/xx, 000/xxx, etc
-            zero_repeat = int(math.log10(count)) + 1
-            zero = '0' * zero_repeat
-            line = 'Subject: [%s %s/%d] %s\n' % (prefix, zero, count, text[0])
-
-        # Insert our cover letter
-        elif line.startswith('*** BLURB HERE ***'):
-            # First the blurb test
-            line = '\n'.join(text[1:]) + '\n'
-            if series.get('notes'):
-                line += '\n'.join(series.notes) + '\n'
-
-            # Now the change list
-            out = series.MakeChangeLog(None)
-            line += '\n' + '\n'.join(out)
-        fil.write(line)
-
-    # Insert the base commit and branch
-    if series.base_commit:
-        print(f'base-commit: {series.base_commit.hash}', file=fil)
-    if series.branch:
-        print(f'branch: {series.branch}', file=fil)
-
-    fil.close()
diff --git a/tools/patman/series.py b/tools/patman/series.py
deleted file mode 100644
index ad61bbfa3999..000000000000
--- a/tools/patman/series.py
+++ /dev/null
@@ -1,487 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0+
-# Copyright (c) 2011 The Chromium OS Authors.
-#
-
-from __future__ import print_function
-
-import collections
-import concurrent.futures
-import itertools
-import os
-import sys
-import time
-
-from patman import get_maintainer
-from patman import settings
-from u_boot_pylib import gitutil
-from u_boot_pylib import terminal
-from u_boot_pylib import tools
-
-# Series-xxx tags that we understand
-valid_series = ['to', 'cc', 'version', 'changes', 'prefix', 'notes', 'name',
-                'cover_cc', 'process_log', 'links', 'patchwork_url', 'postfix']
-
-class Series(dict):
-    """Holds information about a patch series, including all tags.
-
-    Vars:
-        cc (list of str): Aliases/emails to Cc all patches to
-        to (list of str): Aliases/emails to send patches to
-        commits (list of Commit): Commit objects, one for each patch
-        cover (list of str): Lines in the cover letter
-        notes (list of str): Lines in the notes
-        changes: (dict) List of changes for each version:
-            key (int): version number
-            value: tuple:
-                commit (Commit): Commit this relates to, or None if related to a
-                    cover letter
-                info (str): change lines for this version (separated by \n)
-        allow_overwrite (bool): Allow tags to overwrite an existing tag
-        base_commit (Commit): Commit object at the base of this series
-        branch (str): Branch name of this series
-        desc (str): Description of the series (cover-letter title)
-        idnum (int or None): Database rowid
-        name (str): Series name, typically the branch name without any numeric
-            suffix
-        _generated_cc (dict) written in MakeCcFile()
-            key: name of patch file
-            value: list of email addresses
-    """
-    def __init__(self):
-        self.cc = []
-        self.to = []
-        self.cover_cc = []
-        self.commits = []
-        self.cover = None
-        self.notes = []
-        self.changes = {}
-        self.allow_overwrite = False
-        self.base_commit = None
-        self.branch = None
-        self.desc = ''
-        self.idnum = None
-        self.name = None
-        self._generated_cc = {}
-
-    # These make us more like a dictionary
-    def __setattr__(self, name, value):
-        self[name] = value
-
-    def __getattr__(self, name):
-        return self[name]
-
-    @staticmethod
-    def from_fields(idnum, name, desc):
-        ser = Series()
-        ser.idnum = idnum
-        ser.name = name
-        ser.desc = desc
-        return ser
-
-    def AddTag(self, commit, line, name, value):
-        """Add a new Series-xxx tag along with its value.
-
-        Args:
-            line: Source line containing tag (useful for debug/error messages)
-            name: Tag name (part after 'Series-')
-            value: Tag value (part after 'Series-xxx: ')
-
-        Returns:
-            String warning if something went wrong, else None
-        """
-        # If we already have it, then add to our list
-        name = name.replace('-', '_')
-        if name in self and not self.allow_overwrite:
-            values = value.split(',')
-            values = [str.strip() for str in values]
-            if type(self[name]) != type([]):
-                raise ValueError("In %s: line '%s': Cannot add another value "
-                        "'%s' to series '%s'" %
-                            (commit.hash, line, values, self[name]))
-            self[name] += values
-
-        # Otherwise just set the value
-        elif name in valid_series:
-            if name=="notes":
-                self[name] = [value]
-            else:
-                self[name] = value
-        else:
-            return ("In %s: line '%s': Unknown 'Series-%s': valid "
-                        "options are %s" % (commit.hash, line, name,
-                            ', '.join(valid_series)))
-        return None
-
-    def AddCommit(self, commit):
-        """Add a commit into our list of commits
-
-        We create a list of tags in the commit subject also.
-
-        Args:
-            commit: Commit object to add
-        """
-        commit.check_tags()
-        self.commits.append(commit)
-
-    def ShowActions(self, args, cmd, process_tags, alias):
-        """Show what actions we will/would perform
-
-        Args:
-            args: List of patch files we created
-            cmd: The git command we would have run
-            process_tags: Process tags as if they were aliases
-            alias (dict): Alias dictionary
-                key: alias
-                value: list of aliases or email addresses
-        """
-        to_set = set(gitutil.build_email_list(self.to, alias));
-        cc_set = set(gitutil.build_email_list(self.cc, alias));
-
-        col = terminal.Color()
-        print('Dry run, so not doing much. But I would do this:')
-        print()
-        print('Send a total of %d patch%s with %scover letter.' % (
-                len(args), '' if len(args) == 1 else 'es',
-                self.get('cover') and 'a ' or 'no '))
-
-        # TODO: Colour the patches according to whether they passed checks
-        for upto in range(len(args)):
-            commit = self.commits[upto]
-            print(col.build(col.GREEN, '   %s' % args[upto]))
-            cc_list = list(self._generated_cc[commit.patch])
-            for email in sorted(set(cc_list) - to_set - cc_set):
-                if email == None:
-                    email = col.build(col.YELLOW, '<alias not found>')
-                if email:
-                    print('      Cc: ', email)
-        print
-        for item in sorted(to_set):
-            print('To:\t ', item)
-        for item in sorted(cc_set - to_set):
-            print('Cc:\t ', item)
-        print('Version: ', self.get('version'))
-        print('Prefix:\t ', self.get('prefix'))
-        print('Postfix:\t ', self.get('postfix'))
-        if self.cover:
-            print('Cover: %d lines' % len(self.cover))
-            cover_cc = gitutil.build_email_list(self.get('cover_cc', ''),
-                                                alias)
-            all_ccs = itertools.chain(cover_cc, *self._generated_cc.values())
-            for email in sorted(set(all_ccs) - to_set - cc_set):
-                    print('      Cc: ', email)
-        if cmd:
-            print('Git command: %s' % cmd)
-
-    def MakeChangeLog(self, commit):
-        """Create a list of changes for each version.
-
-        Return:
-            The change log as a list of strings, one per line
-
-            Changes in v4:
-            - Jog the dial back closer to the widget
-
-            Changes in v2:
-            - Fix the widget
-            - Jog the dial
-
-            If there are no new changes in a patch, a note will be added
-
-            (no changes since v2)
-
-            Changes in v2:
-            - Fix the widget
-            - Jog the dial
-        """
-        # Collect changes from the series and this commit
-        changes = collections.defaultdict(list)
-        for version, changelist in self.changes.items():
-            changes[version] += changelist
-        if commit:
-            for version, changelist in commit.changes.items():
-                changes[version] += [[commit, text] for text in changelist]
-
-        versions = sorted(changes, reverse=True)
-        newest_version = 1
-        if 'version' in self:
-            newest_version = max(newest_version, int(self.version))
-        if versions:
-            newest_version = max(newest_version, versions[0])
-
-        final = []
-        process_it = self.get('process_log', '').split(',')
-        process_it = [item.strip() for item in process_it]
-        need_blank = False
-        for version in versions:
-            out = []
-            for this_commit, text in changes[version]:
-                if commit and this_commit != commit:
-                    continue
-                if 'uniq' not in process_it or text not in out:
-                    out.append(text)
-            if 'sort' in process_it:
-                out = sorted(out)
-            have_changes = len(out) > 0
-            line = 'Changes in v%d:' % version
-            if have_changes:
-                out.insert(0, line)
-                if version < newest_version and len(final) == 0:
-                    out.insert(0, '')
-                    out.insert(0, '(no changes since v%d)' % version)
-                    newest_version = 0
-                # Only add a new line if we output something
-                if need_blank:
-                    out.insert(0, '')
-                    need_blank = False
-            final += out
-            need_blank = need_blank or have_changes
-
-        if len(final) > 0:
-            final.append('')
-        elif newest_version != 1:
-            final = ['(no changes since v1)', '']
-        return final
-
-    def DoChecks(self):
-        """Check that each version has a change log
-
-        Print an error if something is wrong.
-        """
-        col = terminal.Color()
-        if self.get('version'):
-            changes_copy = dict(self.changes)
-            for version in range(1, int(self.version) + 1):
-                if self.changes.get(version):
-                    del changes_copy[version]
-                else:
-                    if version > 1:
-                        str = 'Change log missing for v%d' % version
-                        print(col.build(col.RED, str))
-            for version in changes_copy:
-                str = 'Change log for unknown version v%d' % version
-                print(col.build(col.RED, str))
-        elif self.changes:
-            str = 'Change log exists, but no version is set'
-            print(col.build(col.RED, str))
-
-    def GetCcForCommit(self, commit, process_tags, warn_on_error,
-                       add_maintainers, limit, get_maintainer_script,
-                       all_skips, alias, cwd):
-        """Get the email CCs to use with a particular commit
-
-        Uses subject tags and get_maintainers.pl script to find people to cc
-        on a patch
-
-        Args:
-            commit (Commit): Commit to process
-            process_tags (bool): Process tags as if they were aliases
-            warn_on_error (bool): True to print a warning when an alias fails to
-                match, False to ignore it.
-            add_maintainers (bool or list of str): Either:
-                True/False to call the get_maintainers to CC maintainers
-                List of maintainers to include (for testing)
-            limit (int): Limit the length of the Cc list (None if no limit)
-            get_maintainer_script (str): The file name of the get_maintainer.pl
-                script (or compatible).
-            all_skips (set of str): Updated to include the set of bouncing email
-                addresses that were dropped from the output. This is essentially
-                a return value from this function.
-            alias (dict): Alias dictionary
-                key: alias
-                value: list of aliases or email addresses
-            cwd (str): Path to use for patch filenames (None to use current dir)
-
-        Returns:
-            list of str: List of email addresses to cc
-        """
-        cc = []
-        if process_tags:
-            cc += gitutil.build_email_list(commit.tags, alias,
-                                           warn_on_error=warn_on_error)
-        cc += gitutil.build_email_list(commit.cc_list, alias,
-                                       warn_on_error=warn_on_error)
-        if type(add_maintainers) == type(cc):
-            cc += add_maintainers
-        elif add_maintainers:
-            fname = os.path.join(cwd or '', commit.patch)
-            cc += get_maintainer.get_maintainer(get_maintainer_script, fname)
-        all_skips |= set(cc) & set(settings.bounces)
-        cc = list(set(cc) - set(settings.bounces))
-        if limit is not None:
-            cc = cc[:limit]
-        return cc
-
-    def MakeCcFile(self, process_tags, cover_fname, warn_on_error,
-                   add_maintainers, limit, get_maintainer_script, alias,
-                   cwd=None):
-        """Make a cc file for us to use for per-commit Cc automation
-
-        Also stores in self._generated_cc to make ShowActions() faster.
-
-        Args:
-            process_tags (bool): Process tags as if they were aliases
-            cover_fname (str): If non-None the name of the cover letter.
-            warn_on_error (bool): True to print a warning when an alias fails to
-                match, False to ignore it.
-            add_maintainers (bool or list of str): Either:
-                True/False to call the get_maintainers to CC maintainers
-                List of maintainers to include (for testing)
-            limit (int): Limit the length of the Cc list (None if no limit)
-            get_maintainer_script (str): The file name of the get_maintainer.pl
-                script (or compatible).
-            alias (dict): Alias dictionary
-                key: alias
-                value: list of aliases or email addresses
-            cwd (str): Path to use for patch filenames (None to use current dir)
-        Return:
-            Filename of temp file created
-        """
-        col = terminal.Color()
-        # Look for commit tags (of the form 'xxx:' at the start of the subject)
-        fname = '/tmp/patman.%d' % os.getpid()
-        fd = open(fname, 'w', encoding='utf-8')
-        all_ccs = []
-        all_skips = set()
-        with concurrent.futures.ThreadPoolExecutor(max_workers=16) as executor:
-            for i, commit in enumerate(self.commits):
-                commit.seq = i
-                commit.future = executor.submit(
-                    self.GetCcForCommit, commit, process_tags, warn_on_error,
-                    add_maintainers, limit, get_maintainer_script, all_skips,
-                    alias, cwd)
-
-            # Show progress any commits that are taking forever
-            lastlen = 0
-            while True:
-                left = [commit for commit in self.commits
-                        if not commit.future.done()]
-                if not left:
-                    break
-                names = ', '.join(f'{c.seq + 1}:{c.subject}'
-                                  for c in left[:2])
-                out = f'\r{len(left)} remaining: {names}'[:79]
-                spaces = ' ' * (lastlen - len(out))
-                if lastlen:  # Don't print anything the first time
-                    print(out, spaces, end='')
-                    sys.stdout.flush()
-                lastlen = len(out)
-                time.sleep(.25)
-            print(f'\rdone{" " * lastlen}\r', end='')
-            print('Cc processing complete')
-
-        for commit in self.commits:
-            cc = commit.future.result()
-            all_ccs += cc
-            print(commit.patch, '\0'.join(sorted(set(cc))), file=fd)
-            self._generated_cc[commit.patch] = cc
-
-        for x in sorted(all_skips):
-            print(col.build(col.YELLOW, f'Skipping "{x}"'))
-
-        if cover_fname:
-            cover_cc = gitutil.build_email_list(
-                self.get('cover_cc', ''), alias)
-            cover_cc = list(set(cover_cc + all_ccs))
-            if limit is not None:
-                cover_cc = cover_cc[:limit]
-            cc_list = '\0'.join([x for x in sorted(cover_cc)])
-            print(cover_fname, cc_list, file=fd)
-
-        fd.close()
-        return fname
-
-    def AddChange(self, version, commit, info):
-        """Add a new change line to a version.
-
-        This will later appear in the change log.
-
-        Args:
-            version (int): version number to add change list to
-            commit (Commit): Commit this relates to, or None if related to a
-                cover letter
-            info (str): change lines for this version (separated by \n)
-        """
-        if not self.changes.get(version):
-            self.changes[version] = []
-        self.changes[version].append([commit, info])
-
-    def GetPatchPrefix(self):
-        """Get the patch version string
-
-        Return:
-            Patch string, like 'RFC PATCH v5' or just 'PATCH'
-        """
-        git_prefix = gitutil.get_default_subject_prefix()
-        if git_prefix:
-            git_prefix = '%s][' % git_prefix
-        else:
-            git_prefix = ''
-
-        version = ''
-        if self.get('version'):
-            version = ' v%s' % self['version']
-
-        # Get patch name prefix
-        prefix = ''
-        if self.get('prefix'):
-            prefix = '%s ' % self['prefix']
-
-        postfix = ''
-        if self.get('postfix'):
-           postfix = ' %s' % self['postfix']
-        return '%s%sPATCH%s%s' % (git_prefix, prefix, postfix, version)
-
-    def get_links(self, links_str=None, cur_version=None):
-        """Look up the patchwork links for each version
-
-        Args:
-            links_str (str): Links string to parse, or None to use self.links
-            cur_version (int): Default version to assume for un-versioned links,
-                or None to use self.version
-
-        Return:
-            dict:
-                key (int): Version number
-                value (str): Link string
-        """
-        if links_str is None:
-            links_str = self.links if 'links' in self else ''
-        if cur_version is None:
-            cur_version = int(self.version) if 'version' in self else 1
-        assert isinstance(cur_version, int)
-        links = {}
-        for item in links_str.split():
-            if ':' in item:
-                version, link = item.split(':')
-                links[int(version)] = link
-            else:
-                links[cur_version] = item
-        return links
-
-    def build_links(self, links):
-        """Build a string containing the links
-
-        Args:
-            links (dict):
-                key (int): Version number
-                value (str): Link string
-
-        Return:
-            str: Link string, e.g. '2:4433 1:2872'
-        """
-        out = ''
-        for vers in sorted(links.keys(), reverse=True):
-            out += f' {vers}:{links[vers]}'
-        return out[1:]
-
-    def get_link_for_version(self, find_vers, links_str=None):
-        """Look up the patchwork link for a particular version
-
-        Args:
-            find_vers (int): Version to find
-            links_str (str): Links string to parse, or None to use self.links
-
-        Return:
-            str: Series-links entry for that version, or None if not found
-        """
-        return self.get_links(links_str).get(find_vers)
diff --git a/tools/patman/settings.py b/tools/patman/settings.py
deleted file mode 100644
index fe65b1d3fb73..000000000000
--- a/tools/patman/settings.py
+++ /dev/null
@@ -1,444 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0+
-# Copyright (c) 2011 The Chromium OS Authors.
-# Copyright (c) 2022 Maxim Cournoyer <maxim.cournoyer@savoirfairelinux.com>
-#
-
-try:
-    import configparser as ConfigParser
-except Exception:
-    import ConfigParser
-
-import argparse
-from io import StringIO
-import os
-import re
-import sys
-
-from u_boot_pylib import gitutil
-
-"""Default settings per-project.
-
-These are used by _ProjectConfigParser.  Settings names should match
-the "dest" of the option parser from patman.py.
-"""
-_default_settings = {
-    "u-boot": {},
-    "linux": {
-        "process_tags": "False",
-        "check_patch_use_tree": "True",
-    },
-    "gcc": {
-        "process_tags": "False",
-        "add_signoff": "False",
-        "check_patch": "False",
-    },
-}
-
-
-class _ProjectConfigParser(ConfigParser.ConfigParser):
-    """ConfigParser that handles projects.
-
-    There are two main goals of this class:
-    - Load project-specific default settings.
-    - Merge general default settings/aliases with project-specific ones.
-
-    # Sample config used for tests below...
-    >>> from io import StringIO
-    >>> sample_config = '''
-    ... [alias]
-    ... me: Peter P. <likesspiders@example.com>
-    ... enemies: Evil <evil@example.com>
-    ...
-    ... [sm_alias]
-    ... enemies: Green G. <ugly@example.com>
-    ...
-    ... [sm2_alias]
-    ... enemies: Doc O. <pus@example.com>
-    ...
-    ... [settings]
-    ... am_hero: True
-    ... '''
-
-    # Check to make sure that bogus project gets general alias.
-    >>> config = _ProjectConfigParser("zzz")
-    >>> config.read_file(StringIO(sample_config))
-    >>> str(config.get("alias", "enemies"))
-    'Evil <evil@example.com>'
-
-    # Check to make sure that alias gets overridden by project.
-    >>> config = _ProjectConfigParser("sm")
-    >>> config.read_file(StringIO(sample_config))
-    >>> str(config.get("alias", "enemies"))
-    'Green G. <ugly@example.com>'
-
-    # Check to make sure that settings get merged with project.
-    >>> config = _ProjectConfigParser("linux")
-    >>> config.read_file(StringIO(sample_config))
-    >>> sorted((str(a), str(b)) for (a, b) in config.items("settings"))
-    [('am_hero', 'True'), ('check_patch_use_tree', 'True'), ('process_tags', 'False')]
-
-    # Check to make sure that settings works with unknown project.
-    >>> config = _ProjectConfigParser("unknown")
-    >>> config.read_file(StringIO(sample_config))
-    >>> sorted((str(a), str(b)) for (a, b) in config.items("settings"))
-    [('am_hero', 'True')]
-    """
-    def __init__(self, project_name):
-        """Construct _ProjectConfigParser.
-
-        In addition to standard ConfigParser initialization, this also
-        loads project defaults.
-
-        Args:
-            project_name: The name of the project.
-        """
-        self._project_name = project_name
-        ConfigParser.ConfigParser.__init__(self)
-
-        # Update the project settings in the config based on
-        # the _default_settings global.
-        project_settings = "%s_settings" % project_name
-        if not self.has_section(project_settings):
-            self.add_section(project_settings)
-        project_defaults = _default_settings.get(project_name, {})
-        for setting_name, setting_value in project_defaults.items():
-            self.set(project_settings, setting_name, setting_value)
-
-    def get(self, section, option, *args, **kwargs):
-        """Extend ConfigParser to try project_section before section.
-
-        Args:
-            See ConfigParser.
-        Returns:
-            See ConfigParser.
-        """
-        try:
-            val = ConfigParser.ConfigParser.get(
-                self, "%s_%s" % (self._project_name, section), option,
-                *args, **kwargs
-            )
-        except (ConfigParser.NoSectionError, ConfigParser.NoOptionError):
-            val = ConfigParser.ConfigParser.get(
-                self, section, option, *args, **kwargs
-            )
-        return val
-
-    def items(self, section, *args, **kwargs):
-        """Extend ConfigParser to add project_section to section.
-
-        Args:
-            See ConfigParser.
-        Returns:
-            See ConfigParser.
-        """
-        project_items = []
-        has_project_section = False
-        top_items = []
-
-        # Get items from the project section
-        try:
-            project_items = ConfigParser.ConfigParser.items(
-                self, "%s_%s" % (self._project_name, section), *args, **kwargs
-            )
-            has_project_section = True
-        except ConfigParser.NoSectionError:
-            pass
-
-        # Get top-level items
-        try:
-            top_items = ConfigParser.ConfigParser.items(
-                self, section, *args, **kwargs
-            )
-        except ConfigParser.NoSectionError:
-            # If neither section exists raise the error on...
-            if not has_project_section:
-                raise
-
-        item_dict = dict(top_items)
-        item_dict.update(project_items)
-        return {(item, val) for item, val in item_dict.items()}
-
-
-def ReadGitAliases(fname):
-    """Read a git alias file. This is in the form used by git:
-
-    alias uboot  u-boot@lists.u-boot-project.org
-    alias wd     Wolfgang Denk <wd@denx.de>
-
-    Args:
-        fname: Filename to read
-    """
-    try:
-        fd = open(fname, 'r', encoding='utf-8')
-    except IOError:
-        print("Warning: Cannot find alias file '%s'" % fname)
-        return
-
-    re_line = re.compile(r'alias\s+(\S+)\s+(.*)')
-    for line in fd.readlines():
-        line = line.strip()
-        if not line or line[0] == '#':
-            continue
-
-        m = re_line.match(line)
-        if not m:
-            print("Warning: Alias file line '%s' not understood" % line)
-            continue
-
-        list = alias.get(m.group(1), [])
-        for item in m.group(2).split(','):
-            item = item.strip()
-            if item:
-                list.append(item)
-        alias[m.group(1)] = list
-
-    fd.close()
-
-
-def CreatePatmanConfigFile(config_fname):
-    """Creates a config file under $(HOME)/.patman if it can't find one.
-
-    Args:
-        config_fname: Default config filename i.e., $(HOME)/.patman
-
-    Returns:
-        None
-    """
-    name = gitutil.get_default_user_name()
-    if name is None:
-        name = input("Enter name: ")
-
-    email = gitutil.get_default_user_email()
-
-    if email is None:
-        email = input("Enter email: ")
-
-    try:
-        f = open(config_fname, 'w')
-    except IOError:
-        print("Couldn't create patman config file\n")
-        raise
-
-    print('''[alias]
-me: %s <%s>
-
-[bounces]
-nxp = Zhikang Zhang <zhikang.zhang@nxp.com>
-''' % (name, email), file=f)
-    f.close()
-
-
-def _UpdateDefaults(main_parser, config, argv):
-    """Update the given OptionParser defaults based on config.
-
-    We'll walk through all of the settings from all parsers.
-    For each setting we'll look for a default in the option parser.
-    If it's found we'll update the option parser default.
-
-    The idea here is that the .patman file should be able to update
-    defaults but that command line flags should still have the final
-    say.
-
-    Args:
-        parser: An instance of an ArgumentParser whose defaults will be
-            updated.
-        config: An instance of _ProjectConfigParser that we will query
-            for settings.
-        argv (list of str or None): Arguments to parse
-    """
-    # Find all the parsers and subparsers
-    parsers = [main_parser]
-    parsers += [subparser for action in main_parser._actions
-                if isinstance(action, argparse._SubParsersAction)
-                for _, subparser in action.choices.items()]
-
-    # Collect the defaults from each parser
-    defaults = {}
-    parser_defaults = []
-    argv = list(argv)
-    orig_argv = argv
-
-    bad = False
-    full_parser_list = []
-    for parser in parsers:
-        argv_list = [orig_argv]
-        special_cases = []
-        if hasattr(parser, 'defaults_cmds'):
-           special_cases = parser.defaults_cmds
-        for action in parser._actions:
-            if action.choices:
-                argv_list = []
-                for choice in action.choices:
-                    argv = None
-                    for case in special_cases:
-                        if case[0] == choice:
-                            argv = case
-                    argv_list.append(argv or [choice])
-
-        for argv in argv_list:
-            parser.message = None
-            old_val = parser.catch_error
-            try:
-                parser.catch_error = True
-                pdefs = parser.parse_known_args(argv)[0]
-            finally:
-                parser.catch_error = old_val
-
-            # if parser.message:
-                # print('bad', argv, parser.message)
-                # bad = True
-
-            parser_defaults.append(pdefs)
-            defaults.update(vars(pdefs))
-            full_parser_list.append(parser)
-    if bad:
-        print('Internal parsing error')
-        sys.exit(1)
-
-    # Go through the settings and collect defaults
-    for name, val in config.items('settings'):
-        if name in defaults:
-            default_val = defaults[name]
-            if isinstance(default_val, bool):
-                val = config.getboolean('settings', name)
-            elif isinstance(default_val, int):
-                val = config.getint('settings', name)
-            elif isinstance(default_val, str):
-                val = config.get('settings', name)
-            defaults[name] = val
-        else:
-            print("WARNING: Unknown setting %s" % name)
-    if 'cmd' in defaults:
-        del defaults['cmd']
-    if 'subcmd' in defaults:
-        del defaults['subcmd']
-
-    # Set all the defaults and manually propagate them to subparsers
-    main_parser.set_defaults(**defaults)
-    assert len(full_parser_list) == len(parser_defaults)
-    for parser, pdefs in zip(full_parser_list, parser_defaults):
-        parser.set_defaults(**{k: v for k, v in defaults.items()
-                               if k in pdefs})
-    return defaults
-
-
-def _ReadAliasFile(fname):
-    """Read in the U-Boot git alias file if it exists.
-
-    Args:
-        fname: Filename to read.
-    """
-    if os.path.exists(fname):
-        bad_line = None
-        with open(fname, encoding='utf-8') as fd:
-            linenum = 0
-            for line in fd:
-                linenum += 1
-                line = line.strip()
-                if not line or line.startswith('#'):
-                    continue
-                words = line.split(None, 2)
-                if len(words) < 3 or words[0] != 'alias':
-                    if not bad_line:
-                        bad_line = "%s:%d:Invalid line '%s'" % (fname, linenum,
-                                                                line)
-                    continue
-                alias[words[1]] = [s.strip() for s in words[2].split(',')]
-        if bad_line:
-            print(bad_line)
-
-
-def _ReadBouncesFile(fname):
-    """Read in the bounces file if it exists
-
-    Args:
-        fname: Filename to read.
-    """
-    if os.path.exists(fname):
-        with open(fname) as fd:
-            for line in fd:
-                if line.startswith('#'):
-                    continue
-                bounces.add(line.strip())
-
-
-def GetItems(config, section):
-    """Get the items from a section of the config.
-
-    Args:
-        config: _ProjectConfigParser object containing settings
-        section: name of section to retrieve
-
-    Returns:
-        List of (name, value) tuples for the section
-    """
-    try:
-        return config.items(section)
-    except ConfigParser.NoSectionError:
-        return []
-
-
-def Setup(parser, project_name, argv, config_fname=None):
-    """Set up the settings module by reading config files.
-
-    Unless `config_fname` is specified, a `.patman` config file local
-    to the git repository is consulted, followed by the global
-    `$HOME/.patman`. If none exists, the later is created. Values
-    defined in the local config file take precedence over those
-    defined in the global one.
-
-    Args:
-        parser:         The parser to update.
-        project_name:   Name of project that we're working on; we'll look
-            for sections named "project_section" as well.
-        config_fname:   Config filename to read, or None for default, or False
-            for an empty config.  An error is raised if it does not exist.
-        argv (list of str or None): Arguments to parse, or None for default
-    """
-    # First read the git alias file if available
-    _ReadAliasFile('doc/git-mailrc')
-    config = _ProjectConfigParser(project_name)
-
-    if config_fname and not os.path.exists(config_fname):
-        raise Exception(f'provided {config_fname} does not exist')
-
-    if config_fname is None:
-        config_fname = '%s/.patman' % os.getenv('HOME')
-    git_local_config_fname = os.path.join(gitutil.get_top_level() or '',
-                                          '.patman')
-
-    has_config = False
-    has_git_local_config = False
-    if config_fname is not False:
-        has_config = os.path.exists(config_fname)
-        has_git_local_config = os.path.exists(git_local_config_fname)
-
-    # Read the git local config last, so that its values override
-    # those of the global config, if any.
-    if has_config:
-        config.read(config_fname)
-    if has_git_local_config:
-        config.read(git_local_config_fname)
-
-    if config_fname is not False and not (has_config or has_git_local_config):
-        print("No config file found.\nCreating ~/.patman...\n")
-        CreatePatmanConfigFile(config_fname)
-
-    for name, value in GetItems(config, 'alias'):
-        alias[name] = value.split(',')
-
-    _ReadBouncesFile('doc/bounces')
-    for name, value in GetItems(config, 'bounces'):
-        bounces.add(value)
-
-    return _UpdateDefaults(parser, config, argv)
-
-
-# These are the aliases we understand, indexed by alias. Each member is a list.
-alias = {}
-bounces = set()
-
-if __name__ == "__main__":
-    import doctest
-
-    doctest.testmod()

-- 
2.34.1

