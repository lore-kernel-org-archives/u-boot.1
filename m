Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3E4606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 03:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=h4bHzn2o;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iq2X0wdJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB82A404A8;
	Wed, 30 Dec 2026 03:12:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ygwKkzZnIqRh; Wed, 30 Dec 2026 03:12:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org F3FB7403E0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798600336;
	b=s7pnJ3CK806L/zuubcKbhmp6hKkuSUKPHGc8RIdTvwPncmsISR8LJcrS0XNxsB2hn/te
	 g7j7jUHBQFD13f49C8YF0xtpAroCkCMB7d3aQQ2fkHlk4SG7V04/z2J5LblDDpYxzL9kJ
	 ohNEgebsnRpoBo3jqyoFCNZYvcI26AqyW/QmQetZeLnwPkQjCoTvUUH0n9WIoflmo6KBv
	 8rTEzhy/8em6wKFtr2+UBQPk24JJYxC0NgfZV8v5kW38J/TqeIgdpK1hGgPSNEVbym9fc
	 Ee41YuCcmO8axLQI9ugApbntcA1bEEHmgfXEqVsLu0KlEAAPdf4PYXYaEL1m5VytSbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798600336;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Reply-To:Errors-To;
	bh=jDMIg0JdDn/weKFLDf+SqyWEXjH8Jv2YsukuIDNEies=;
	b=f9nI5wPqcBBUo9Cx8QnWXyIYlVtpkpxrXqlRC93a0SBtgB1Ca/Y+SgUFesqKrje4CRZU
	 rxyQYpftHAwMwu1lC7VW2l/fzIDudgwFj7loaRkVLdYKB5chqaB34e1dnx9YcUBSYbo+w
	 Tuor6V94ClC7ncpwhOo9MCksUxFfIWj5AFGFjv0pqR07l6pzLK+jn4NQsrcUI1TWGmlGW
	 uBuV9yFS6twP8SmZqgbgCwbUXlcjoDNHySeJXZxHzjD/ICzaP2Ct1XWpJoe4+LBTc10f9
	 zL/mBcHK3JBrS1MRrQ/OphLc35FtzT/VVeVpsXgkJ6SOHWMLGfaUtuxIS3EWJ+l7L9Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iq2X0wdJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798600336;
	bh=jDMIg0JdDn/weKFLDf+SqyWEXjH8Jv2YsukuIDNEies=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=h4bHzn2om6MqILtgK7GpSG3WkakXfayIOC8rPLOgX+nJp24kNKy2UU/xYLCrkcQ0g
	 AMZ5kSHSUTkhjduDzJSph6vQLGO7zTCY8seqHXZVaL12lijbbvGyaSCSWX3V9RdXLK
	 7TBx5CjYgTTfpqH/VqkbWbGrFK4B2vrSQOStL5ISrNlnfg9adVvJOliPi92Q7YxkOQ
	 WB+lcQu+WmLOiv0W5rGLg22HW74c+acml4LI9dTGBaVu9p1GZjC1u+deACzkzHPU7z
	 RGDCFMzAzsn8Z1A/dX4AvHWvKjS17Zu+3/ut4NmutuQEQAllhcgZJooCfoDVzIv5IA
	 yqqGQyp94jBhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F3FB7403E0;
	Wed, 30 Dec 2026 03:12:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 242403F3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 03:12:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 15BFC403E0
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 03:12:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0iwPqoquomx2 for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 03:12:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5347640296
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+iav.iav.lv@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Iq2X0wdJ
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5347640296
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 03:12:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D3C5A41396;
 Wed, 30 Dec 2026 03:12:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 4AC3C1F000D9;
 Wed, 30 Dec 2026 03:12:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798600331;
 bh=jDMIg0JdDn/weKFLDf+SqyWEXjH8Jv2YsukuIDNEies=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=Iq2X0wdJ4PWRQmqy9kXey8O/L2k8y2mhVZY+Omh4f6bCPDZ/dVAL6AxGs7HQYxqqG
 GJtowk6f2soaAnTVv5ZRStXolTboy54vAcGdeusPVa7T9uJeK4jzlNDFgVTpzqiBGT
 dpmlkbbJKtG+tATU0qDbF8jS6C50Kz5y1wl6py+CJT7KgTqYhtLvLAx0K5/4fsVs35
 cJSew6NiDdi+XrT350t1UhaYalZp8gRynR4kUxW8djUOVtcefcKNA4brvuQuSkklSG
 OGSGeIXQ0lAhFE63ShDLpfrydczLKSvE+STLq6sINKUGioSz1juo1qJdovqItXs1Ur
 LgQRwlwPYDayQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9F9545898D;
 Wed, 30 Dec 2026 03:12:10 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Subject: [PATCH 0/2] arm: mvebu: helios4: standard boot and btrfs
Date: Wed, 30 Dec 2026 03:12:05 +0000
Message-Id: <20261230-helios4-bootstd-v1-0-1236ecbaa98c@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MMQqAMAxA0atIZgsmlg5eRRyqjRoQK00RoXh3i
 +Mb/i+gnIQVhqZA4ltU4lmBbQPL7s+NjYRqoI4cUt+ZnQ+Jas0cY9YcjHeEFp1DDgS1uhKv8vz
 HcXrfDzZLppVhAAAA
X-Change-ID: 20261230-helios4-bootstd-a62141661ed2
To: u-boot@lists.u-boot-project.org
Cc: Dennis Gilmore <dgilmore@redhat.com>, Tom Rini <trini@konsulko.com>, 
 Stefan Roese <stefan.roese@mailbox.org>, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=772; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=uTrlDk2/GUl+x/FL5eZ2shuBX5kd/siH4Qjj38FwBS8=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkmZR1KjnNM/8z+l5l9bdoEuSmy/1dsLlO+ze+we7XBy
 yb+fzlzOkpZGMS4GGTFFFkmHNK4lbHk6l9/D/MHMHNYmUCGMHBxCsBEZNgY/mkHlneW7vu6zUzO
 t/bClVMFKuprpr8yrVt/y8K+b121tSQjw6ZHQpNTOua+O36g6U/2y86eDaZ/avizle3k1nKlJDz
 axg0A
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: iav@iav.lv
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move Helios4 from distro boot to standard boot, and let it boot from
btrfs.

Tested on a Helios4: boots from the SD card with btrfs, from a USB drive
and from a SATA disk that is not the first one. Network boot was tested
only up to fetching the pxelinux config file.

---
Igor Velkov (2):
      arm: mvebu: helios4: switch to standard boot
      arm: mvebu: helios4: enable btrfs

 board/kobol/helios4/helios4.env |  4 +++
 configs/helios4_defconfig       |  5 ++--
 include/configs/helios4.h       | 61 +----------------------------------------
 3 files changed, 8 insertions(+), 62 deletions(-)
---
base-commit: 1f8da958b8a043e343d6e4e20cde117f9b456116
change-id: 20261230-helios4-bootstd-a62141661ed2

Best regards,
-- 
Igor Velkov <iav@iav.lv>


