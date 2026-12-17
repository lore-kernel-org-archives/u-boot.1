Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6F8606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 14:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kAI/MDV8;
	dkim=pass (1024-bit key, unprotected) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=hKmV7Pib
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 767CC82287;
	Thu, 17 Dec 2026 14:55:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id utCxJLkezUND; Thu, 17 Dec 2026 14:55:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 79D7E8227A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797519309;
	b=kElKElBkzUgeHY+oC4oRUi1uwY0rW58nuHFFj/i8D7gGc5Zd49LwMI2DrGk67qHaE9tl
	 60lkhTiSoB6eXZIzlwTx2vqfRgdvJuCqWoyCEs/NsXDznL41XOKi3fpKI/06gAMgontcP
	 o9z/c2AaXWk7k28CekuuiOIJB9DW7xNtkf5b/2ykfARmaeRW9DbEWFfW5/KCW+fv2CCG5
	 tb9ls+xe7gn5u5CtAhrsjjXOwgpy2Zs4oOLaXNgOre45vb9XrAl3u8XV+6ZDmiJ0TwmID
	 cF3/k+QNGDPmIcLR7RbjfVVlZcdsegks1MRGlB3CIpwbC+0TnewCTn8KXgrMoji0JeQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797519309;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=8CKPAlS32qSAZE+PHTBE/AU0d6DB4pPiu3CByC095gQ=;
	b=R+kuo5MfL+EgCdTj8ir/IxwNmg41PB0yZ2RRP6YPgmu4+9SF/vzQHM1FCX0sE7AsoCZ0
	 8Nad+/TczOgBeP8z8MRV6i5UXhQCgg3527KzGi+CA0dQ/69A88A2X3Ie52VnrQDph/IRQ
	 5i8wWyQj8lFwWAqwtk5SCBDfRJ3ysUMQEYimUp7aT+iECHottr4mLCqWwn/BRPq8e04F8
	 7aiqzskP0tVjCTW0Q3y1f51Wg2biU6narUBb3wmpzqKdp5GotsZUbMUS7dTqWNqHuyRog
	 2HgkE7PY5hDRUQDpbtKUDEIF14w3lqAK3j89rL3ToosGo4MWbov4lA1SIVFFuVjkHYA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797519309;
	bh=8CKPAlS32qSAZE+PHTBE/AU0d6DB4pPiu3CByC095gQ=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=kAI/MDV88gTbcq6evYe0OvD5lukEIVF59TMA23MXCKfoZ8NJ7fIf3dx7+YePjevA9
	 LGH0uR5okUYo06d55Dg6L5gIFnOW7t530lsC0LE3IPYsB+14FifoCMt4eNAPQl4DNN
	 bqtXUZtIgb9SgGx9694Wi9k3TgqsQYZNwBlVM0e/qA5zOleMrlmXxcMHt5kNALRMBv
	 7TXZ39K+cYorMJJFKiZeyPZUZIePMdvYrXguqzKdMv5paVzmyIgCUl4A2nsnv6HMA2
	 uBeTiWXpAiiRhjMnSVdmqnmpZa5x+sChAxLyHmzvGmr72ctvA9LzWuJBb9YBdnGqMc
	 cLBDVAFcI0Xbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 79D7E8227A;
	Thu, 17 Dec 2026 14:55:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B973F105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:39:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9FDE741021
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:39:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4SZh3cMaPQsy for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 14:39:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2CD0840C51
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:470:a085:999::25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:470:a085:999::25; helo=mail.netbsd.org;
 envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256
 header.s=20240131 header.b=hKmV7Pib
Received: from mail.netbsd.org (mail.NetBSD.org [IPv6:2001:470:a085:999::25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2CD0840C51
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:39:37 +0000 (UTC)
From: Behzat Erte <berte@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1797518376;
 bh=8CKPAlS32qSAZE+PHTBE/AU0d6DB4pPiu3CByC095gQ=;
 h=From:Subject:Date:To:Cc;
 b=hKmV7Pibk3Cg9r7YjGA6bRaqz/UuXvnCBDoUNUUNaRD02e/k9d4Z0R8dNDFFDdTH7
 e8VObWS1w1P6mtC3mzYdW9xWmjtxnhTmoYE2KG0Wj4GTlsupORr75706YdLo9KbXeX
 0RDewm9zN5LpvjKhvp41fKV6MIiB05+TtX+9wGtA=
Subject: [PATCH v2 0/6] Read and write BSD FFS filesystems
Date: Thu, 17 Dec 2026 15:05:42 +0100
Message-Id: <20261217-bsd-ffs-v2-0-f215daf35391@netbsd.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNOw7CMAyGr1J5xoK6KAiughicxKFhCCguBanq3
 RvD+P3PBVRqFoVLt0CVOWt+lga06yCMXO6COTYGOpDrqR/Qa8SUFM/uRIlZ4jE5aOlXlZS/v6X
 r7c/69g8Jk9Ut4VkFfeUSRpPsTT5725oJzYR13QB4w3wFkAAAAA==
X-Change-ID: 20261213-bsd-ffs-9672faaed4f6
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
X-Mailer: b4 0.16.0
X-Mailman-Approved-At: Thu, 17 Dec 2026 14:55:08 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

Thanks for the review, Tom. I've kept the FFS commands alongside
the generic ones. Patches 1-3 read NetBSD FFS and FreeBSD UFS.
Patches 4-6 add optional support for creating and updating files.

All 26 sandbox tests passed with both NetBSD and FreeBSD makefs.
I stopped sandbox after each sector write during FFSv2 fragment
relocation. The old fragments stayed allocated until the inode
pointed to the new block.

On SUJ volumes, U-Boot sets FS_NEEDSFSCK before writing allocation
maps. FreeBSD 14.4 recovered both simulated interruptions. It also
ran a full fsck on the control image without that flag.

On an Orange Pi Zero with the 64-bit offset fix, I ran 307 writes
each on FFSv1, FFSv2 and UFS2 with SUJ. Readback passed after reset.
I booted NetBSD 11.1 from FFS and fsck_ffs found both FFS volumes
clean. The SUJ power cut test used an earlier build based on
496cb67596cf.

CI needs an image rebuild for makefs. For offsets above 4 GiB on ARMv7,
also apply "fs: Keep 64-bit file positions and sizes on 32-bit targets".

---
Changes in v2:
- Name on-disk offsets and use SZ_* and sizeof() for sizes.
- Share FFS image creation in fs_helper.py and move tests to test_fs/.
- Link to v1: https://patchwork.ozlabs.org/project/uboot/list/?series=540077

---
Behzat Erte (6):
      fs: ffs: Add read support for BSD FFS
      cmd: Add ffsls, ffssize and ffsload
      test: Exercise FFS reads on sandbox
      fs: ffs: Create and extend regular files
      cmd: Add ffswrite for writable FFS volumes
      test: Check FFS allocation and writes past EOF

 MAINTAINERS                       |   10 +
 cmd/Kconfig                       |    7 +
 cmd/Makefile                      |    1 +
 cmd/ffs.c                         |   47 +
 configs/sandbox_defconfig         |    2 +
 doc/usage/cmd/ffs.rst             |   43 +
 doc/usage/cmd/ffswrite.rst        |   44 +
 fs/Kconfig                        |    2 +
 fs/Makefile                       |    1 +
 fs/ffs/Kconfig                    |   16 +
 fs/ffs/Makefile                   |    4 +
 fs/ffs/ffs.c                      | 1839 +++++++++++++++++++++++++++++++++++++
 fs/fs.c                           |   23 +
 include/ffs.h                     |   26 +
 include/fs.h                      |    1 +
 test/py/tests/fs_helper.py        |   11 +
 test/py/tests/test_fs/test_ffs.py |  651 +++++++++++++
 tools/docker/Dockerfile           |    1 +
 18 files changed, 2729 insertions(+)
---
base-commit: b931b651a1f0af844c8045fb6eb35c8e34c04630
change-id: 20261213-bsd-ffs-9672faaed4f6

Best regards,
--  
Behzat Erte <berte@netbsd.org>

