Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF5A606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 12:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CMhgFg5a;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=jfIE3o4w
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BD11781ECB;
	Thu, 10 Dec 2026 12:58:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5gly_yzIOtqs; Thu, 10 Dec 2026 12:58:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 21B5C81FCD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796907489;
	b=F/iHhOCJBL4wBXlDz6//Vh+t/PWFw5RDWy59EfmT/LZsOJa9X/WdhLHG8P4GvmdCr9MC
	 v0577QoO0lc7/w6L9H//z860doFe+/HnEuj3uUsPX4mRx+UOScKyQb1R6eyr+EgUgxDw4
	 L6WbuVoWvJoAqkCDKSXq2CB2mCxcqygApMvhX7DeAYInGmqX0Vv1VNekrO1hxz5Pf6/65
	 vqy6InQC67zx4XfPq5+Jbu5QLjS4eLXzfrerkngIds/GHV5ZFQDqUa6arRgBIO1tylu8z
	 lgCmXatV8F9Dx8Ei9Y5kpE7qAYRZdbwYvIhlXfhuv6Wnd7rX4pYpBpToFJKaMwPBDGA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796907489;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Virus-Scanned:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mbSYWE3YqwY8O6IQkipOn0ZjtVRWF9Q/s7Iaj5VuicA=;
	b=MGPu7ZKLZRW8sG9bKhTisBRiX85M5BQDrPakWGM+B2Oa8Un8Z2l2IGWssLLbZ7fU9RS/
	 QzNS+z53pZDiTvwLvfiZytJeXqpsCrjRGbjrF+9Vb5k4dT1yJpAbRdAu0bt9OLPqCeMje
	 xK8/VYMEG7IuJrTA6Ipr3tAMxHGDROHZ62q3QhkkEAwx6GDNQT65GvufQ1bpn1uNbjJmz
	 axsZXaMUvJRqRf1DA2EHEGPPFu15xP/38s/QL/pXhQ7jMTLx0woTNrlfBiqLPSoDiv/qc
	 oRJ+mDl+zUExY3iba/HBDkUMibjvLxt6YO73B29YyxTZIr/tCpkUhmG279Zh7b8niNw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796907489;
	bh=mbSYWE3YqwY8O6IQkipOn0ZjtVRWF9Q/s7Iaj5VuicA=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=CMhgFg5aFQre1g8hlpTDpWrRdBLMdltfCrzp53xtq044UEfzGZ08NNaH3GVjSUhm7
	 iPOpjolOPm1z0NYZvoJkitLyIvSZWmzhHK7eiE8pIqqyTcfWbi3L1+387KBFp1Qzyn
	 2SLYKCX1lAxyC8bjfpazE6fYpwE35Y437JukTJAL9VHDvPTsVTVfWF1MzzYxows/a+
	 BfMPUFXegXFVPqcxACwqc7owZCWocSNIKjoFa4dr0NGleYrN5SAx2O4MDRd0V0PrQV
	 5htvmLXNIsmouyGfWW8cciu9CBqvRx95W6EDMb9OFPpm9lgE7YvPBr7PWpSfK/2FwZ
	 TMtNVAdF839cQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 21B5C81FCD;
	Thu, 10 Dec 2026 12:58:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C7401478
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:58:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 761ED605D3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:58:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N9FmY_5xkwNZ for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 12:58:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2801D605AC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=188.40.3.216
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=188.40.3.216;
 helo=www537.your-server.de; envelope-from=max.merchel@ew.tq-group.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ew.tq-group.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com
 header.a=rsa-sha256 header.s=default2602 header.b=jfIE3o4w
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2801D605AC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=ew.tq-group.com; s=default2602; h=Cc:To:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Message-Id:Date:Subject:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References;
 bh=mbSYWE3YqwY8O6IQkipOn0ZjtVRWF9Q/s7Iaj5VuicA=; b=jfIE3o4wkPacel8Vu8eAqQhZWS
 G9EZqjQRx7qepndsMWitcq7GZWS+9lv/h22oAO2M8vK9xp9lVcLajlN5Oa6T65gLfpNZOE5O6ba0E
 Z6rvlL/iR5aVyYExPzWe9Nc9897IPr27RVMebhZbv7JGfl2Fheey1jseXmgqTFJUjOJ3IZ4Fw/EJp
 9wfRwzWl9ZpDzOKAbTdAHvzO3lNB/5/AijuzjN9duAJr2+kOtWcuTLuf7KA2O1QiirOLzGPwc5J10
 wZNnrr/SPRZ9+hm2+uclCAMjQjNG//c0lr8k8iy5ACQgg1NJ/0bvX3itTbvHwwAdmEI21VA/4gSMP
 TuQ+t17A==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
 by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.96.2) (envelope-from <Max.Merchel@ew.tq-group.com>)
 id 1xbdif-000Gvh-2n; Thu, 10 Dec 2026 13:57:57 +0100
Received: from localhost ([127.0.0.1])
 by sslproxy03.your-server.de with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <Max.Merchel@ew.tq-group.com>)
 id 1xbdie-000O7g-1t; Thu, 10 Dec 2026 13:57:56 +0100
From: Max Merchel <Max.Merchel@ew.tq-group.com>
Subject: [PATCH v2 0/3] tqma6: add uuu config
Date: Thu, 10 Dec 2026 13:57:46 +0100
Message-Id: <20261210-tqma6-uuu-v2-0-611aaa9820cc@ew.tq-group.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23MQQ6DIBCF4auYWXcMTA20XfUejQsqqCwUBaFtD
 Hcvdd3l//Ly7RCMtybArdrBm2SDdXMJOlXQjWoeDFpdGoiR4MQZbuukBMYYUTSN1PIizw0jKP/
 Fm96+D+vRlh5t2Jz/HHTiv/WfkjgyFE+hqVekrlzfzaveVhy8i0vduQnanPMXjgulrqgAAAA=
X-Change-ID: 20261210-tqma6-uuu-6447d7873402
To: u-boot@lists.u-boot-project.org, u-boot@ew.tq-group.com
Cc: Tom Rini <trini@konsulko.com>, Paul Gerber <Paul.Gerber@tq-group.com>, 
 Markus Niebel <Markus.Niebel@ew.tq-group.com>, 
 Max Merchel <max.merchel@ew.tq-group.com>, 
 Alexander Feilke <alexander.feilke@ew.tq-group.com>, 
 Max Merchel <Max.Merchel@ew.tq-group.com>
X-Mailer: b4 0.14.3
X-Virus-Scanned: Clear (ClamAV 1.4.7/28207/Thu Dec 10 07:26:00 2026)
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds UUU support and convert the old README to RST format

Signed-off-by: Max Merchel <Max.Merchel@ew.tq-group.com>
---
Changes in v2:
- Fix SPL hang during boot from MMC/SPI.
- Link to v1: https://lore.kernel.org/r/20261210-tqma6-uuu-v1-0-6b6d2fa2a91d@ew.tq-group.com

---
Alexander Feilke (1):
      configs: tqma6: Add defconfigs for UUU images

Max Merchel (2):
      boards: tqma6_mba6: Check environment configuration before returning values
      doc: board: Add TQMa6 README

 board/tq/tqma6/README              |  38 --------------
 board/tq/tqma6/tqma6_mba6.c        |  14 ++---
 configs/tqma6_mba6_uuu.config      |  21 ++++++++
 configs/tqma6dl_mba6_uuu_defconfig |   2 +
 configs/tqma6q_mba6_uuu_defconfig  |   2 +
 configs/tqma6s_mba6_uuu_defconfig  |   2 +
 doc/board/tq/index.rst             |   1 +
 doc/board/tq/tqma6.rst             | 102 +++++++++++++++++++++++++++++++++++++
 8 files changed, 138 insertions(+), 44 deletions(-)
---
base-commit: 6b3c50cf1c16c7e4215a4f37032f1fcf252e3018
change-id: 20261210-tqma6-uuu-6447d7873402

Best regards,
-- 
Max Merchel <Max.Merchel@ew.tq-group.com>

