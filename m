Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E30C1606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 20:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VxWM01JA;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=SyLpasGz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 532F9608C3;
	Fri,  1 Jan 2027 20:43:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ubbTLoNu6qf3; Fri,  1 Jan 2027 20:43:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6C0F160618
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798836236;
	b=bCkCBc3/V3cAR6YHFwnmul7/NOdr+mv0o9HHB9dcIkEGPt3adDOpOXUdue4MHpx2tX1O
	 yeiKl4hdsVqbsdpVlqnlDsihkEA/oM02wrnzIxtqUk3UWZquMhcQEzfvbVLG1k5LtoxHb
	 fiwyYp/tmSlCd1KoUhH6cyWay6GRFk5FMKOknZlni8YsOeRoB3kIKvXZUrdzZbfWFR5DC
	 /NkBlZgaG44yU8s28gMUZfwhhC6lx8kiW2R9GElsYRnBTTMb3KSbbVnZq0DCEiJaO4rmZ
	 DM98t6YQ/QFBU2i+HerbIlUbYGTnc52zcgA14bNFp9o4XuGP47QphRo0g74SZS4c4sw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798836236;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=BsYIY1wfFjkZihwmwIddztUzmGLzJRRTczdnKQaCYQg=;
	b=WLuOjwUrwCqLhTSD1xMNACes5zZmuT1Hbbic1SAXZvpWZWp/e4f1wHyxfS1GqPaZ6130
	 pe30Pf+e5YugJ400n3959vjUIo6gSHYzz58RGopElROgpptnwi83TFoJbEc0xEG1KIQFn
	 UK9DF1S4/vHRdxoMiegEM2LkbnV7WHhdziDkC9sP5NcVMD3gKXGyz5P8G3DDoijPZh30e
	 eR2cwxEHr1ZlBhnN8mscmBt3yrtPrlj+2j/UgFL8gjxYtvppsZEO21S/GOja+n+5GGPVg
	 NE2ATFkjx/9Axu9diYFLNcKmKEIJu1Tz6K66LZlYXFSahHBMCfpQNdt3WF6BhHZK8eg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=SyLpasGz;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798836236;
	bh=BsYIY1wfFjkZihwmwIddztUzmGLzJRRTczdnKQaCYQg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=VxWM01JAvs+U9ZAiWX0f6nT+Wto2YkJOQAFLlMjNtCKhnveDXUGODuS8RBX4OmmgL
	 kcuZ7YfpE3I1snTHuDA60scv2QEw/rtPAjCfK75LlnUmqL5jFopydInH94k3sxN5WK
	 azGmZzoNvU6AakUfzSHbwI4sQT9gxeD5Xs1bhMmaAeKJNEYVDjUmUaCCr7I99J2JQD
	 Oixe/LbOx/sy03Guc3HM+MkQTvgv/b98/zVFDoEtO4wdXQK617w9O/qy/J/WJfH5fL
	 uMsJIlYE/htPLJbx6YG1bLO4z1b2lUoXuI5/TnIXgMWMczthhDEQozpJ8+O5V09xHh
	 tTa+dAdPRbx+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6C0F160618;
	Fri,  1 Jan 2027 20:43:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A36C106
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 20:43:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 10A1460606
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 20:43:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dxn81FGhZBuh for <u-boot@lists.u-boot-project.org>;
 Fri,  1 Jan 2027 20:43:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 72A1660618
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.121
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.121;
 helo=smtp-relay-canonical-1.canonical.com;
 envelope-from=heinrich.schuchardt@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=SyLpasGz
Received: from smtp-relay-canonical-1.canonical.com
 (smtp-relay-canonical-1.canonical.com [185.125.188.121])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 72A1660618
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 20:43:50 +0000 (UTC)
Received: from LT03.fritz.box (ip-084-119-040-110.um24.pools.vodafone-ip.de
 [84.119.40.110])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-1.canonical.com (Postfix) with ESMTPSA id D17EC3F9B0; 
 Fri,  1 Jan 2027 20:43:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798836228;
 bh=BsYIY1wfFjkZihwmwIddztUzmGLzJRRTczdnKQaCYQg=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=SyLpasGzTjLhj/XSpAwJjndfEgqi2xwX67YvzrmVtnNUW0uGnNoN5b3wJQYe8Sw9O
 ILMuMqidQcEimTYwWD5hyeFmxkRKk8Zx7JkMjKQIXAVCDnIAcG4CE8qkZ57Ki9RLDl
 esNklMhsBl/Zz8J79NLbvlWCZQYSWYKVBbN1iLJFDvYMmoQ9LFA47F8f+url+FPWaa
 9DnxltEo4BrQq6rr5Afr340p3Gf576VEXA8ZaxpCNJP08EoXbkK9NXKdidZID6Ro57
 sLef9zySuGBaUzimNNjC515mv/LCA/R6OiBu2Hgc85NbWMlrT/9KMiqfL1zMs0q1rL
 VEIqYU9/UAy+PgdimvEcZ1F3EG5anfLJ7ChrkvVipuAPRxPlnVUllXpwJqjq4Lo2t7
 3OV+1NRjfhjPqZ/eTP7DjJYNt/MvQD+z+InVcjfgPSVM68y/Iwctjv4Xyh5YukrZLs
 PMgu1aKYRHHlK9lO+LOEtbX1OXE/rlbxUgE4OLfNfZY2RBytroruKRhV9NLhuClsXL
 C83elkR2xX7H5R6xCYv+YIttd+hB90golAKMKh4CGjeOFnsco/h1iqZIPIgrZwRqDq
 DcG6zy5DLlXBFlQSPMwzNgMPgBWBX5FCfUTGyfVVokhbluPheH2yMpATxFsbmNYDBz
 uUJhNLdwl8+lG50HZA6sdNgQ=
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
To: Tim Ouyang <tim609@andestech.com>,
	Leo Liang <leo.liang@sifive.com>
Cc: Yao Zi <me@ziyao.cc>, Tom Rini <trini@konsulko.com>,
 Michal Simek <michal.simek@amd.com>,
 Nikita Shubin <nikita.shubin@maquefel.me>,
 Casey Connolly <casey.connolly@linaro.org>,
 Quentin Schulz <quentin.schulz@cherry.de>, u-boot@lists.u-boot-project.org,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: [PATCH 0/2] riscv: fix hang on reset with an ELF image on QEMU
Date: Fri,  1 Jan 2027 21:43:41 +0100
Message-ID: <20270101204343.2681171-1-heinrich.schuchardt@canonical.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since QEMU commit 971851b04638 an ELF image passed with -bios is loaded
only once and is not restored on reset. U-Boot's hart_lottery then still
holds the value of the previous boot, all harts wait for a boot hart and
U-Boot hangs. This breaks the EFI selftest 'watchdog reboot' on
qemu-riscv32 and qemu-riscv64. A raw u-boot.bin is not affected.

Patch 1 adds a weak function sysreset_prepare() which is called by
sysreset_walk_halt() before the reset.

Patch 2 implements it on RISC-V to restore hart_lottery and
available_harts_lock at the load address.

Not covered are resets which do not pass through sysreset_walk_halt(),
e.g. system_reset in the QEMU monitor.

Link: https://gitlab.com/qemu-project/qemu/-/work_items/5300

Heinrich Schuchardt (2):
  sysreset: add weak function sysreset_prepare()
  riscv: restore boot locks before system reset

 arch/riscv/cpu/cpu.c               | 19 +++++++++++++++++++
 drivers/sysreset/sysreset-uclass.c |  6 ++++++
 include/sysreset.h                 |  8 ++++++++
 3 files changed, 33 insertions(+)

-- 
2.53.0

