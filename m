Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18385606A327
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 21:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TAQ3hNQk;
	dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=aTr3oJ5n
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BDE4C80E6B;
	Sun, 13 Dec 2026 21:58:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yOA3Df_SgTTh; Sun, 13 Dec 2026 21:58:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 56D6580E73
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199084;
	b=slaAwlXgqLWo4y4NTCrX3XQMfAxYUC+TM+DZsrLyEwlPMc1KVntaW5NX8+bOQ13sDc8K
	 TSdZ2ZyP6O+KrACSs96qB7zwJssaAuec0FV9KeOSBK8S2o/bEytRU5gpMUxcj4LNVXujP
	 2fPYgbFfmRz1mNNwd1/7mdYW3fVvRYShKGGQoTmr2eQ8QeFwIzkmh4tprw+sWIdI7ix3O
	 FNZZkWcfgQI1oCr8qz4jcVZFgJXZt5yKcsPauSEAYwjoqI6vZXH1frmHRSBHtrgT7GI9X
	 JjW0D52CQx4ocsBYTOWHwh8u5fobWdXk95Uylvc3QZjooxu/OAxncUQsnmU72Oe55Vg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199084;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=aOKJE5FMd2nPXgrO/0bHC4tIP7XJsHyfTIOGmOwEbGA=;
	b=fHxJj/gkEMWhOApQayWntxoldRRooF7QEd2RX/mWzIy6GtazeWidN24Wj2xC5jEssEtN
	 GUv+7SsupCh8lOALo7eyw7OccIpbioCc3if30SkJ5r9DNIKNkRoN9sXZiDMBRJbhYjcQe
	 5F82dpPqjR99chYTAs4JdN/xENAMyH/Fg7tkGh1JRA65mmMtVNGuJpX1hPTJcRkZrDdDp
	 s+wL9xQ6SLHM9e7939Tiqm+eK8MJ5OY0EwqGNZ142LcnaA0GkSmJjMgOWIPqfParztzxY
	 3cQQspsHDk+1H6YVb+Yg/4mM71lmAfWkKp9l7AdE0JMb3DRJpX1hUXrf39jSYOWCI7w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=netbsd.org;
	dkim=pass header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=aTr3oJ5n;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797199084;
	bh=aOKJE5FMd2nPXgrO/0bHC4tIP7XJsHyfTIOGmOwEbGA=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=TAQ3hNQkoIj+YP95NxacQgS2ZPxOMNFzxXQcTlCybk5LOvi7UIhIFcIgXB2QZq6cq
	 BchjQ68leexUtSR7KM/EgBgVrt8ARExBnU5uf6M+M4DZ5q6UmXoL593XsT8hZGUVZX
	 UOj3qpOjYNHKzDwW9NeMMmlM+0G5XMpkdNm2i1aYlTx0kHT7V7JLeZMTGHnUoHogEM
	 25T1HZeQ6FxAWB49kQFUn0TcpXs8utDrKmdZ1pF74FY4XS3e8B0aHakhMoxQg3sOfM
	 FzyudfwBNPkJXvkqnfvNwddx81f5kMNpzuqj6jSDDKeJGbNh6WtRhXkHwajpyAZNph
	 MAs6jNKROJyHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 56D6580E73;
	Sun, 13 Dec 2026 21:58:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id ACEA1762
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 21:35:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AA47B80E2B
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 21:35:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hs5LI0B9JthS for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 21:35:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4163980E29
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:470:a085:999::25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:470:a085:999::25; helo=mail.netbsd.org;
 envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256
 header.s=20240131 header.b=aTr3oJ5n
Received: from mail.netbsd.org (mail.NetBSD.org [IPv6:2001:470:a085:999::25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4163980E29
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 21:35:15 +0000 (UTC)
From: Behzat Erte <berte@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1797197202;
 bh=aOKJE5FMd2nPXgrO/0bHC4tIP7XJsHyfTIOGmOwEbGA=;
 h=From:Subject:Date:To:Cc;
 b=aTr3oJ5nWToMJ/RyjodAamFCqGo33hZoMJ9Bj8wvf6FLqBdc4aKrT63AdqhvqmN1G
 oxW3wsMGMMpTegG18ddkBd1SwRsUVDN/JsDqQ4cJ3qKKMtcnO8B07yP7bajieZ8mnN
 n9Db9C9JVUGOucOH0kokzKb1UpkIajfGa76I6wnI=
Subject: [PATCH RFC 0/6] Read and write BSD FFS filesystems
Date: Sun, 13 Dec 2026 22:23:35 +0100
Message-Id: <20261213-bsd-ffs-v1-0-13c5c8d1240c@netbsd.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCMBAAv1L27IKJJaJXwQf0Kj1sko1dD1GyV
 QqlfzfR4wzDrKBchBXO3QqFP6LyzBXMroMwUb4zSqwMdm+dseaAXiOmpHhyR5uIOPbJQa1fhZM
 sv9MNhusFxr/Ut39wmNujZZ6U0RfKYWqqnTIvM2zbFzuxCK+LAAAA
X-Change-ID: 20261213-bsd-ffs-9672faaed4f6
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
X-Mailer: b4 0.16.0
X-Mailman-Approved-At: Sun, 13 Dec 2026 21:57:51 +0000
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

I first posted an FFS patch to NetBSD port-arm in February 2018.
Eight years later, I finally found time to revisit it and add write
support.

Patches 1-3 let U-Boot load files directly from NetBSD FFS and
FreeBSD UFS partitions. Patches 4-6 add optional support for creating
and updating regular files. The series applies to next. To test file
positions above 4 GiB on ARMv7, please also apply the separate patch
"fs: Keep 64-bit file positions and sizes on 32-bit targets".

The sandbox tests use makefs for both byte orders. The CI image
needs a rebuild to pick up makefs from the Dockerfile change.

I tested an earlier version on an Orange Pi Zero. I loaded BOOTARM.EFI
from the NetBSD root partition and ran 307 writes on each of three
volumes (FFSv1, FFSv2 and FreeBSD UFS2 with SUJ). I also cut power
once during a 32 MiB write to the SUJ volume. On a copy of the card,
FreeBSD 14.4 recovered the first 2,228,224 bytes of the file. The
existing test files retained their hashes.

Would you keep the FFS commands alongside the generic commands?
I'd also appreciate feedback on the SUJ handling and the order in
which the driver releases fragments when a file grows.

Earlier discussion: NetBSD port-arm, 23 February 2018, msg004650
Project: NetBSD wiki, projects/project/u-boot-ffs/

---
Behzat Erte (6):
      fs: ffs: Add read support for BSD FFS
      cmd: Add ffsls, ffssize and ffsload
      test: Exercise FFS reads on sandbox
      fs: ffs: Create and extend regular files
      cmd: Add ffswrite for writable FFS volumes
      test: Check FFS allocation and writes past EOF

 MAINTAINERS                |   10 +
 cmd/Kconfig                |    7 +
 cmd/Makefile               |    1 +
 cmd/ffs.c                  |   47 ++
 configs/sandbox_defconfig  |    2 +
 doc/usage/cmd/ffs.rst      |   43 ++
 doc/usage/cmd/ffswrite.rst |   44 ++
 fs/Kconfig                 |    2 +
 fs/Makefile                |    1 +
 fs/ffs/Kconfig             |   16 +
 fs/ffs/Makefile            |    4 +
 fs/ffs/ffs.c               | 1793 ++++++++++++++++++++++++++++++++++++++++++++
 fs/fs.c                    |   23 +
 include/ffs.h              |   26 +
 include/fs.h               |    1 +
 test/py/tests/test_ffs.py  |  659 ++++++++++++++++
 tools/docker/Dockerfile    |    1 +
 17 files changed, 2680 insertions(+)
---
base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
change-id: 20261213-bsd-ffs-9672faaed4f6

Best regards,
--  
Behzat Erte <berte@netbsd.org>

