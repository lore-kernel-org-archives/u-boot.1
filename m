Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C523B606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VdPeWlt4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GsXycot3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9AE1E60681;
	Mon, 30 Nov 2026 07:17:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UYtydnPNA07o; Mon, 30 Nov 2026 07:17:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D636160660
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796023062;
	b=dIwGMrh6FlpqpW0txB0Gh8p47wxGC13K+lYNP0r3HM2SI55uaAzDdRFjnC1o6FZ9Dce0
	 EW2emLX4p8aNY4rBvaSqfL2dSosMIBlWxtFAiUH2/6vb9TOUh0IK0Go9/VK2qMOnT3RdJ
	 072FTdEw0k+wLFr0mfkFdzBUTtcF0CqEUteiH34MSyl9vADAF1ZdPPtzgP5W+tMGlgPJj
	 fJS+ZjfgxVDLz9rGpAmdII3k92BMbBwdlmWS6bgY2IgRvYVZ88vU6X3j+H9SPPzKoGT3c
	 ys7WSjuELTcHXN1vYjst4ZfPttZvU3XmqHl4/WQGqnxOFYwnHxYAl2CRIzelNxmun0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796023062;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WxSp1RnHAbCsv/fc9ptSNnA8RTgknIUHNVBB4/Jvre8=;
	b=ItSdimWJamjuuSp4Zxaji5M8nrvl+bj3OXoMTAy2FDOGor8u7/KaRchqUNZJ5+EDFSf/
	 qVzlvnVPR1WACWLd8vXvhSNgZkmffxKeJ9STYdOWDSarD1bLCEX2Hu1nUqCcK8m1yY8rk
	 ZlEMOdFof2TP8WlULz9NlynqT+G6Dz0RHVZ0ngen7/eLe+bw7x/m0nNO2qOCRNmKw287z
	 VlXDGTxd5VDsGvJyIdasnZHFHkIKoJIc10128TprR2ubS1Y27EwXe5cMPWd2Ue1eLeJMD
	 A57RZdvTDac/y1fWNhbvziE8In5CMRXIMy4CnbmngFaC914MbZDDAlgnac+McKDQQgg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796023062;
	bh=WxSp1RnHAbCsv/fc9ptSNnA8RTgknIUHNVBB4/Jvre8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VdPeWlt4rQXPK7EAs/VwQovk7xOoCgVmL1JiTrTzGNW+8/78kXdTPJ71159tPCKdi
	 wJQl4FRX8mqBX5/E5liP/8jDNQTi+iBcj9N23MhRbyq04i9IIAWoIoDSs9vYDQKhXJ
	 SjSwrxlA1EWIwNlT9j08f3It94SyTO3ZGTQ+WS3WowIfa+JPMudmiD5+CMYWE4eOjT
	 taJk9xwdkQ5ZUAwEd3YesRSuQRPtBKyoddwb2yxiWkIyLBy5xSouMb+IqNmXhr02Dc
	 7A7VvPytY+wTPAzlgpJVLHFj8CugA5Eow7B6Z+DOsTKE1WYjZK9CFt9OkSdEfNfuFT
	 PCYiXBY3ctCAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D636160660;
	Mon, 30 Nov 2026 07:17:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A61B266
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:14:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1C7C940086
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:14:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sIROa19nKzhc for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 06:14:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6CC7D4005B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com;
 envelope-from=sycamoremoon376@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=GsXycot3
Received: from mail-pl1-x62e.google.com (mail-pl1-x62e.google.com
 [IPv6:2607:f8b0:4864:20::62e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6CC7D4005B
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:14:22 +0000 (UTC)
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f01f296937so69474725ad.3
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795932862; x=1796537662;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=WxSp1RnHAbCsv/fc9ptSNnA8RTgknIUHNVBB4/Jvre8=;
 b=GsXycot3GclWnYKh0YuA+nwuwgO49GALsZQCWgrConn3FQLrCF9XlSuGi9qpBSwbnx
 rySgixxpy/BqHQw5LdjbbMkVfWKDEe/58j92tYmYBW50FFlb5SadtahrAZnt99FoLyhG
 uC2BOpVDJpwbOSu9sxcLytlM34NIfLpomBESobNYDRpkQcx/DdOo6Bt5AGUvy0ZMXVDU
 DBFZVRPOkYWqbErsyjzkCBrmL/rfHBGBywC7PggDeo3gMHy8mJm9ESF4wa5FxLAMzcAH
 eM9ty5eZQWHBCQfF4Fi57EQUN0D4/VMjMr4bX4qUS1TuRpgyD/kB84FbgXo32dVpDAJU
 djvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795932862; x=1796537662;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WxSp1RnHAbCsv/fc9ptSNnA8RTgknIUHNVBB4/Jvre8=;
 b=FNq9HlceFdRH1WMOgQyPkHchz65UpzJF+jVNe2XIMjKSRZN2E1F6HKmW50Z0Qqqq7d
 ab3d4bg+eFrqscab1hZNjek/DExyeTlxKeKhBSB3QOdB3o+jqasKBNsbliL4k+XsMpsH
 N9yCuMZXREqwWBFCAcqhVEpLQK3F2BC3RQaqBaspD3cBLAJE6YPO1/I/TQgViBnP50Qu
 BTtEHU7XYQDmt7sknT0DBfMOn1duYer8dKepTNfa4C8nJ8ma4v46G4Y26eJ79j1JHlaV
 E6OGwUR3W7KhCCxR21yP22dDWyFIGJHvRhZrsw46vg75kSySuE8a3rdWGQdjJH9SBdeE
 uxoA==
X-Gm-Message-State: APuU4Z9c4PODH5dOdg8GIF9ExJBYvPF4WhH47nuGECUKXGpSjTX9ZBMN
 X7gvDWB4wQh+grl7GqqGDxXEG8YQzAapdlqNYFuDRyw/uI3ldVImgV0zGxClZwhyEVU=
X-Gm-Gg: AZFdTZcSHeLCtlFzpvqU2xLBaYZV10G/wUBDj0PDiDQLNVGfmYFbg6buSv5aXbgY6IV
 0+4HSAs9fQS2fMrX7O/eYEVMkxBp6hbVeIq+oEcD33/IkIYzwsjNnM3VsUoBIuEsmJTtBEHQFvl
 aFbVUynKzCK/xraMNemD0mBdu25erANJmSC9r+wRy2w52PhfdCz86UBeWStBp0MHhOfftnP+oXW
 BsCtF7lSxq812HHUgZ/IJ7BLHp3L6fNPN+DFxGa+fuw/SuvRxaAsodLwzDdvX2HaCZg/syw487I
 oc9/huTV27gdIBuH1O7Pcaf8ttqaeUTDIVdYWdmnJ3CZObu/sdQflmNvfinfCi7Tp9/KBMowbuW
 DEK11ppg1a2lBr3NSGhuu9L4D72q1hzq/7u414VVnf8HaLpYpHezDSZMPpW5awVY4YEIqIDomVx
 V9hvv4ij0CSYeBOHx4uioR5d0LHduI2edvzX9a73bKN1ffmgkmt4f02IViCfjUzIDikGnGixr+P
 R2CsCqF8tKwUw81eCqz9gxo+wibdU511YZvnvx77pwUqAa5ahr6FKp2ZpUKFgQ1xu0rVxX92BFY
 5SBTsCSeHc8/muEelKdnFMIZCJ9feZ6YN3AxM+qzKFx8WhE=
X-Received: by 2002:a17:903:1c3:b0:2f0:41c7:9a3c with SMTP id
 d9443c01a7336-2f041c7b2ebmr313380295ad.8.1795932861619; 
 Sat, 28 Nov 2026 22:14:21 -0800 (PST)
Received: from morise.tail.syca.top ([20.89.104.82])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f099a4d875sm104243055ad.37.2026.11.28.22.14.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 22:14:21 -0800 (PST)
From: Zixian Zeng <sycamoremoon376@gmail.com>
To: u-boot@lists.u-boot-project.org, u-boot-spacemit@groups.io,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>
Cc: Zixian Zeng <sycamoremoon376@gmail.com>, Tom Rini <trini@konsulko.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Huan Zhou <pericycle.cc@gmail.com>, Guodong Xu <guodong.xu@riscstar.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Julien Stephan <jstephan@baylibre.com>, Johan Jonker <jbx6244@gmail.com>,
 David Lechner <dlechner@baylibre.com>,
 Raymond Mao <raymond.mao@riscstar.com>,
 Eric Chung <eric.chung@riscstar.com>, Yixun Lan <dlan@kernel.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Guodong Xu <guodong@riscstar.com>, E Shattow <e@freeshell.de>,
 Yao Zi <me@ziyao.cc>
Subject: [PATCH v4 2/2] configs: spacemit: k1: enable Ethernet support
Date: Sun, 29 Nov 2026 14:14:03 +0800
Message-ID: <20261129-b4-k1-emac-v4-2-3df1a62ad0bb@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129-b4-k1-emac-v4-0-3df1a62ad0bb@gmail.com>
References: <20261129-b4-k1-emac-v4-0-3df1a62ad0bb@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795932734; l=982;
 i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id;
 bh=XXet3oY74JmM+MHkmnBAMc6n2XQq1ypQXjBtOCliD6I=;
 b=NqT16sR4n9Bm7yqvgnckRY/cyRvcTTasgiQHjn1YUo5J/tDV9J7Cf+ks8SlbDDfviktbNeD6Q
 XQ7vtFs7LsnAU+CyPf1KJyKobLpTFvMvqersxyMe8Gg2cs0vS8aav1i
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519;
 pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 07:17:35 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the K1 Ethernet MAC, Realtek PHY driver, and network commands.

Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
---
 configs/spacemit_k1_defconfig | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/configs/spacemit_k1_defconfig b/configs/spacemit_k1_defconfig
index d9cb6c8cebc..ce0ec4e80f7 100644
--- a/configs/spacemit_k1_defconfig
+++ b/configs/spacemit_k1_defconfig
@@ -53,6 +53,7 @@ CONFIG_SPL_POWER=y
 CONFIG_SPL_SPI_LOAD=y
 CONFIG_SYS_SPI_U_BOOT_OFFS=0x000a0000
 CONFIG_HUSH_PARSER=y
+CONFIG_ID_EEPROM=y
 CONFIG_CMD_TLV_EEPROM=y
 CONFIG_SPL_CMD_TLV_EEPROM=y
 CONFIG_CMD_MEMINFO=y
@@ -64,6 +65,12 @@ CONFIG_CMD_SPI=y
 CONFIG_CMD_USB=y
 CONFIG_CMD_EXT4=y
 CONFIG_CMD_FAT=y
+CONFIG_CMD_DHCP=y
+CONFIG_CMD_MII=y
+CONFIG_CMD_PING=y
+CONFIG_SPACEMIT_K1_EMAC=y
+CONFIG_PHY_REALTEK=y
+CONFIG_PHY_GIGE=y
 CONFIG_EFI_PARTITION=y
 CONFIG_OF_UPSTREAM=y
 CONFIG_OF_LIST="spacemit/k1-bananapi-f3 spacemit/k1-musepi-pro"

-- 
2.56.0

