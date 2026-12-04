Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C844D606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 12:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NHqaBVF6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z87E7gh3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3532A61BBC;
	Fri,  4 Dec 2026 12:08:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EKfB7Q39qrD8; Fri,  4 Dec 2026 12:08:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4074361B81
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796386098;
	b=S/ABK0fpIBVVwRy20k07GI8sK9BFYsJ6jYGRkbTWMb5yD60iA6mil2F2gWvphqiSm7l0
	 Nc2crPiIaByj4jKxp9VIeiNRcyqs0TyQ/bPiK07wBCe3caMgMDceiSYLXucOY26rnejFg
	 ucTxto3t8gN2nsEybMny2UK2xZQfcLjmdFu+OLjOinLR9KAto5YYKM2v8/71ElmpuY9Ix
	 8PA50enSD8RYAzU6LDffw8m0bf7s21afZLFRwTbeBnARyp8CDQSjNAJMTuG158ZLscQ0Y
	 3GV7cDgjaMJBMWdqJeN/7AxAnxuLKYluZtzDPjIBKUFO+MmmYwfj7zm8B+CHdZf50ow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796386098;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=R588OljFVR4e7FGtx6uXRV91us9YPrBZQNl/wH4MVcU=;
	b=fAH1XNb0vb/tr6zkHvnT7FeDk9PBvIaC88A0GxgCfC+3seX97IUjUnTBmEO6+9GPzzs+
	 Ue0KSgt4w0rTNIutAM4in/CWECwSUCZsmGGC+daUpEjBCp5UAhSoFpIrDqWYdlRVuyhnT
	 hyn6FoI1LiwvMNBU3ObqrBuWBRzOPRbpQRFEHnE+XdMuky6G0+sYOMyD6V86ZyScYqv0C
	 qaJHJdc2cDg27OEnXTIqZUTS5+2SjQQBP/HB7JIJd646gcqvLS/TGuV7F0zYySYMGT+D2
	 lPVvKWnwzBy5beq2Z2dffQ3aHl9MEOklUjTSkzYC0zMwGqWi+SUdBB2k1Urqw0F1Kgg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z87E7gh3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796386098;
	bh=R588OljFVR4e7FGtx6uXRV91us9YPrBZQNl/wH4MVcU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=NHqaBVF6gb/QTGmHobcbJYaUgnCoNb2NV8BiVsWu5/d3MGWQg6pprvzI6kDihFvCI
	 MlnyhRij4vIHHNW2pdVucMgsWXRpY/XChGuXqUfjpAQih28usONgkJ8HpNfV51MaJG
	 PNwNpCwbnbS2eM7iVTjGONWfiMToyIAsaeatxWuYgRvpgXI/m7mFVSYJtg71V43Lc/
	 3THdOJDzNp5ckcIgB3k2EuVb7FizIq4xmPGChWQVerIz4KD0AP14mJtFmaYrlF4dhF
	 WslSQS4wBYCohJulVUdshqJs8jgJhfsS90+hdVfUJcRLHVlPCAVjmqmSvMf5pCKQ0j
	 08geQpivGfiUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4074361B81;
	Fri,  4 Dec 2026 12:08:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DD089158
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 12:08:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CEE5B61B32
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 12:08:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7OGrN5ef33vt for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 12:08:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 180E061772
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=mkorpershoek@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Z87E7gh3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 180E061772
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 12:08:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DFBD140AAB;
 Fri,  4 Dec 2026 12:08:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 397411F000C2;
 Fri,  4 Dec 2026 12:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796386094;
 bh=R588OljFVR4e7FGtx6uXRV91us9YPrBZQNl/wH4MVcU=;
 h=From:To:Cc:Subject:Date;
 b=Z87E7gh3GaL1vl03yvMv/a/hL9wmExF40+MvtWNnIGOt+WDHIpwCdG9swWFRCVa+s
 3vVjGCV5Hfe+sySfEJNBEu1r/UyD5mgZF5oDThi2vsatOppUcV+pkoE8Tn+E4h2n4H
 jHWzdN2/gAYPygm+oBY9vAheSw3JwOklrf/Z0OzBkuyfgL37mAu6tU1jGX3FRvabTK
 XaH3ibP4OXY9wHkd7F6z3Z2NkZr1lxAIpqKHDUQlnyZklxnVyNxhOBaUP20LiL0iqT
 /hhLYUcOpKdLDv8AGXlABsu9TQ+ocpfzQx6i/dHmyg+bUDrpi3vPsfKQCzSxF+kIwu
 sdEj4qmvCwZow==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Arnaud Ferraris
 <arnaud.ferraris@collabora.com>, David Lechner <dlechner@baylibre.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>
Subject: [GIT PULL] Please pull u-boot-dfu-20261204 into main
Date: Fri, 04 Dec 2026 13:08:12 +0100
Message-ID: <xhkdbzeul2qqb.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

Please find the following PR for main:

Fastboot:
* spi: Handle spi_flash_probe_bus_cs() errors properly
* spi: Notify host with FAIL reponse in failure paths
* spi: Add missing newline to erase error message

Sparse:
* Service the watchdog using schedule() when writing each chunk
* Include lib/image-sparse as part of FASTBOOT in MAINTAINERS listing

CI:
* https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu/-/pipelines/2254

Thanks,
Mattijs

The following changes since commit 9d67454e920b3908529c9fc642a8c911db040896:

  Merge tag 'fsl-qoriq-for-2027-01-rc3' of https://git.u-boot-project.org/u-boot/custodians/u-boot-fsl-qoriq (2026-11-24 09:35:00 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-dfu.git tags/u-boot-dfu-20261204

for you to fetch changes up to 3bc50ef4229d4563dc63e1a0eae404948584cce6:

  MAINTAINERS: Add lib/image-sparse to FASTBOOT entry (2026-12-02 14:36:31 +0100)

----------------------------------------------------------------
u-boot-dfu-20261204

Fastboot:
* spi: Handle spi_flash_probe_bus_cs() errors properly
* spi: Notify host with FAIL reponse in failure paths
* spi: Add missing newline to erase error message

Sparse:
* Service the watchdog using schedule() when writing each chunk
* Include lib/image-sparse as part of FASTBOOT in MAINTAINERS listing

----------------------------------------------------------------
Arnaud Ferraris (1):
      lib: sparse: call schedule() during image write

David Lechner (4):
      fastboot: spi_flash: fix getvar partition-size of raw partitions
      fastboot: spi_flash: fix probe error check
      fastboot: spi_flash: fix missing failure responses
      fastboot: spi_flash: add missing newline to erase error message

Mattijs Korpershoek (1):
      MAINTAINERS: Add lib/image-sparse to FASTBOOT entry

 MAINTAINERS                     |  2 ++
 drivers/fastboot/fb_spi_flash.c | 48 +++++++++++++++++++++++++----------------
 lib/image-sparse.c              |  1 +
 3 files changed, 33 insertions(+), 18 deletions(-)
