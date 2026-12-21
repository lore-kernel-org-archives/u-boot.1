Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89BD3606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 20:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Tjamr5Un;
	dkim=pass (1024-bit key, unprotected) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=ODYzcIFz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9A7A0606F0;
	Mon, 21 Dec 2026 20:34:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aXczVlqgELFp; Mon, 21 Dec 2026 20:34:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2E84D60603
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797885269;
	b=rCgQyKCFifTseVp5ZuOJCGkVBRNbQb02bF4WDqYI/Xc+TzsMmJ/C9COD3PR4Kx3HlEP/
	 xxPXdm118L8QIkVFWokfp2uXQgUMnIxMGHcUqfEGAs7ICdkzWLTEQcePSUzPILJd5Jrau
	 fzS/ZOBTTqYfRAfptojzbDfRsThF8ydbUIZHuHD0XtVHf3pfhqilATT3+8KRhP9Vwx04N
	 +7LREQG8RwQOZ3D97k5ILIc285SBUGRpbv3f0EW4rYnnjuGpX0eEdbbzI0Iu1TD+gb17a
	 +S4t2tuor16LELX8kr8DKNC3s9qEHeEXVAUuh0WCyrjMF/4Ncs67Irg0s/GyA1OICgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797885269;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=TRbjj6oe619x06rZnseg0kiaqjzuDlDyJEIpLOaI3h0=;
	b=A54S7Cuj2g137cC/8x81Uga6EmnsNqggmsDPOKPfNWgToacppREu2Ma28vQzuPT9DEt7
	 euSPb8BD9+8fITIiis2sFLByMeAOH8AbJgIvwQpyYH6lTU0xu1vm3p+fwxB0djZvFkxls
	 2ROzrMfGfH3okBjwas0Itnm7pIVClBqyupMmegny06ExXs6bv3KFrDQADNci2QKjWW0r6
	 TUUM7VPHKFE6YY0ciKGZMIji2s8i9OEaQNgJNYEKWlUWZAePfvupAkT+pRK+Y19XqjCM6
	 Rn0aDBSEbhyEEdKcb/eJraW9T4wIBjWHKhXVt0inI3ws8NWKdRlZfRlpRdOvv1Itz3g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=netbsd.org;
	dkim=pass header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=ODYzcIFz;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797885269;
	bh=TRbjj6oe619x06rZnseg0kiaqjzuDlDyJEIpLOaI3h0=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Tjamr5Un+rU7tJgLEw9Y1o45SYOpIElV2/quLs4AI1GZxYR602/ig3wafUAlyJD0f
	 PD4WrrGqk3MCiBqXjvuKgJW3+xgpl2pK8I5ma/sAd44cNonVrkaamaDpfy/OkncvoA
	 Qgz/v7sp1U7CkwLtMHyU0rnIRVXe89pc0fkip0n1rugIbwIgaErYxmf/+cdrgSx1Pd
	 FiQOhkiHhLPsFM4/92FTnxDdeUGsDxkChjFN8LBr4t/eWj//0gxmkvIBIfh1S0Io9K
	 lvP8JeV6lATrnIiDuM7yU9WrwTjw95Hr7SW6el9LaDfteB0we9/XYb8H4Mz1Mr+ZLG
	 eOXK6eVv/77qA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2E84D60603;
	Mon, 21 Dec 2026 20:34:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A79A105
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 18:49:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1C37E605F3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 18:49:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sOzVQyLduW3f for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 18:49:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B8D15605A9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=199.233.217.200
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=199.233.217.200;
 helo=mail.netbsd.org; envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256
 header.s=20240131 header.b=ODYzcIFz
Received: from mail.netbsd.org (mail.netbsd.org [199.233.217.200])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B8D15605A9
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 18:49:43 +0000 (UTC)
From: Behzat Erte <berte@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1797878981;
 bh=TRbjj6oe619x06rZnseg0kiaqjzuDlDyJEIpLOaI3h0=;
 h=From:Subject:Date:To:Cc;
 b=ODYzcIFzZIWR5GteaCNpxiCnEm8ONwAriFKn5viltdyRRSbd99+pm5QPSA+LnB/Od
 /ChYXca231WO3TcalsEHyMJ1p582XgJXBlwzHFPSMdDpS4wDn4NiVmaOVgH1s/pShM
 nqpphZyq10TPtqXcm+u++6DfgzVOM9aMFEsqWvWQ=
Subject: [PATCH v3 0/6] Read and write BSD FFS filesystems
Date: Mon, 21 Dec 2026 19:46:29 +0100
Message-Id: <20261221-bsd-ffs-v3-0-599863f51841@netbsd.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ7CMAwEv1L5jCWaoiD4CuLgJDY1h4BiqJCq/
 h0HjjPanRWMm7LBeVih8aKmj+ow7QbIM9UboxZnCPsQxzBOmKygiOEpHoMQcTlIBF8/G4t+fqX
 L9c/2TnfOr37vi0TGmBrVPHfVI4v33MK2fQEKS40OiQAAAA==
X-Change-ID: 20261213-bsd-ffs-9672faaed4f6
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
X-Mailer: b4 0.16.0
X-Mailman-Approved-At: Mon, 21 Dec 2026 20:34:27 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

Thanks for the suggestion, Tom. FFS now uses the common basic
and symlink tests. The images contain the links since U-Boot
can follow them on FFS but cannot create or replace them.

Patches 1-3 add read support for NetBSD FFS and FreeBSD UFS.
Patches 4-6 add optional writes to regular files. The driver
and commands are unchanged from v2.

CI needs an image rebuild for makefs. For offsets above 4 GiB
on ARMv7, also apply "fs: Keep 64-bit file positions and sizes
on 32-bit targets".

---
Changes in v3:
- Run the shared basic and symlink read tests on FFS.
- Rebase on next.
- Link to v2: https://patchwork.ozlabs.org/project/uboot/list/?series=541018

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

 MAINTAINERS                           |   10 +
 cmd/Kconfig                           |    7 +
 cmd/Makefile                          |    1 +
 cmd/ffs.c                             |   47 +
 configs/sandbox_defconfig             |    2 +
 doc/usage/cmd/ffs.rst                 |   43 +
 doc/usage/cmd/ffswrite.rst            |   44 +
 fs/Kconfig                            |    2 +
 fs/Makefile                           |    1 +
 fs/ffs/Kconfig                        |   16 +
 fs/ffs/Makefile                       |    4 +
 fs/ffs/ffs.c                          | 1839 +++++++++++++++++++++++++++++++++
 fs/fs.c                               |   23 +
 include/ffs.h                         |   26 +
 include/fs.h                          |    1 +
 test/py/tests/fs_helper.py            |   19 +-
 test/py/tests/test_fs/conftest.py     |   58 +-
 test/py/tests/test_fs/test_ffs.py     |  651 ++++++++++++
 test/py/tests/test_fs/test_symlink.py |   41 +-
 tools/docker/Dockerfile               |    1 +
 20 files changed, 2808 insertions(+), 28 deletions(-)
---
base-commit: b93210ed5f54bd80c4f42c451731613526beb517
change-id: 20261213-bsd-ffs-9672faaed4f6

Best regards,
--  
Behzat Erte <berte@netbsd.org>

