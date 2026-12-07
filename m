Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88679606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PTgUj4DA;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=oAFIpchW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5CD3E40743;
	Mon,  7 Dec 2026 16:55:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rMuMvmdJLXqU; Mon,  7 Dec 2026 16:55:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 73BEA4073A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662514;
	b=mZmMjazKTbs3cpxnM9n2RIgoGKibCQZW1OQGMLibaMmWUcjZ3uTtYFDMad/0ILMhOSMD
	 340rgqojKnxBIBJq6ZEWJJARkeg4PfTF5izivvx0h80JTVAkPqfI8dCHL3vQF+01LjAWQ
	 DyNOIbcOg0R5RZtKpl7/fmVKM8EMUe4HC/01yXW0HF10sGv0RWXP5SPdduIuheOX5ligM
	 ksCSCyekAF8xdCI/FNIgntVlrp8KMLJ9zbt/oDwjtgPVCyyBWFI1/GDH716s7hVWCxfqh
	 69G2Er9TZWQesg5qYcSzJKAIb0kdKqS9C1QkTeBZfbuB/iHsZlH9MJZFMQu/nmNckpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662514;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wO+MDQFdfaTdGpjeMPBZquSs6H5ewWDPZqi8Ca4TmPE=;
	b=B3QlSyul9MIhmAcHgybDrFqq9l0tZNG4+fSuTlh0r/12BWhm+W2YNpN5zjAGEv5z2KOL
	 qEXzUYbpZTNq7lHnPaznRba4KXjWVjIZuxJeMS3NxR3+HMn7dnTMbcRohsfkyxxEnwnUg
	 MsOPlIWKmESNKOKuOL3iqyBiOQ9nDgpBbJQ0i9qdorYFjfu05qhh2DqymoBXsHRPaP7PG
	 0q2M3fv0QE1QCDtsI07DCrQjk4Agv9RniLs0E4TAe12IiOxivocM9/o0tfGyMbWXMScMz
	 yTSBpw7i+mYuvP3sodZDaWC/5eZW2mS4Z6wH+CyhXLMLX67j73LIqdhLPMa8gSSNfKw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662514;
	bh=wO+MDQFdfaTdGpjeMPBZquSs6H5ewWDPZqi8Ca4TmPE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PTgUj4DAxQk1OPTcwHpvgnaxAUUTdASxfsGIxDjXbMaS7NrX6YB+/iy7CQmMTDwF6
	 r+4LgF6TTPwxJZlr58EWrc+CoDuTpYDzWAXUQmu10NvsMBaemC2kqOev98QxsGaFlc
	 vWr6geNgSI+1TDACxgeOPk1Y3/0XgsvoO6AJ73OT35AKkCCNTC/0j9S5i2IcHlkBRP
	 p1g2xlVM9NwrN2Lr5QuwEiq1NIc6LhvlF3jyVG9UWyEyBl/S9phNdI9+W211C3muzE
	 O3nc2jzv7lwvp+hFGw5QxIjXKSJwP3aGM1xhyAfT/lMkdK/Sl9L3ZKbXiezYbPaBya
	 27jizBd6/1Fcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 73BEA4073A;
	Mon,  7 Dec 2026 16:55:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 97765B6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7DCC980F4F
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UM1CfR0o01Cx for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:55:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8F3FF80F49
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=oAFIpchW
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8F3FF80F49
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:11 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso15880f8f.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:55:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662509; x=1797267309;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wO+MDQFdfaTdGpjeMPBZquSs6H5ewWDPZqi8Ca4TmPE=;
 b=oAFIpchWPCkjBLBunTUdQbmnywRJwtxZNhfd9WSSM1z1uQhkvo0Um+9M8T7+3gTzXn
 nsTmMOfPc+sBTu2hFx+VEWpdM5K67RNbXzjWtsKRPBLqh2tql+b5R/XVm1Rfn4zTjRAs
 RxRWJbYQTS3ZtlgD7Wd1vaSqDcN7deLp6NLl8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662509; x=1797267309;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wO+MDQFdfaTdGpjeMPBZquSs6H5ewWDPZqi8Ca4TmPE=;
 b=W8Igf0QisUpvMxwh4AmtaDlXb9RuLm93wd2pD+XM6KKjgkBdBgx/W7yRRU/qfb8xMl
 0oTSFGrDyEKQUKVuK0A2DTPC7kPl8FKIpABkwFmcw+1eCaaiiDzw33YMBUO6/eNwRxcP
 heXHsZU98apcFSFbCiwSescAwN5HdUhFHueE4pMh53NFV/fATDJFNo76z7C1wK+Y7g78
 u5n/TuLsw+FFTfOVrJO7X4q3ngidRw9ZFugR1A58ebTkFg6LhQ2VOZwST3pGJGuzEFLH
 wkA74QecyVpnVVMTgPcM1TYKDDigtn1++kfyNV6KZyadRKhgCm1EP3U3h89+bNlSiQiA
 yU8w==
X-Gm-Message-State: AB4q+uHz4jOcRBuB7EJlMhexKEShxVdNHuEksRZzZ/b1QWAU9mDMh3MC
 ZkktImuL2vlfRBuvNFhRwCXHeZ38eQMQNLTOFzukuubfV/vIEgfohgc3ptbPg7nMSxV1n+DNy18
 Xht5S
X-Gm-Gg: AZFdTZfLjtBnaff/KggivR4LeTKme3S8R3eY285dtRNuU9tA1qvvrwFdblAJqIyzWPW
 8wFIbMAyfOqfj2N44ERVOmRDeC9MKInHU+a8/kz9XO6ZXHpC0RhC6l8F1/1jTA6NWXfUp+fLnFX
 gCXf3HWjbLSGQkf53Y5vys/dGy6n8JHS2+Ee7ueyUdXiM+VipQOXVDLrF8lKYjEU9BBXxRq7SM6
 7wIBdGg5CNywlyVqYfpaLjJr+E+GFDPotnO1fORCqTd3pS+oj3v4lvhHqdvVffeAPrjUbikEDET
 wRzHIudlKm29pLw74EXst9IQJxhFy0knk+1Dr3HyGq4EXXa3cYibA75KxbWDLDA4yuI5rx6Z2id
 C8kViNHtXtgIzvjEShwxe0LPdqdcZitVdAs5UiLxTPrKfQBbLR8OWQi6/ANPnmnEZXDqLQnZ29I
 9kdfTGmVm34WT1stpwPKo2aPByFzrDxTFgZ4kg2E2OU3X7QrtM4oA9aolenIbUwc/1tbsmzXI1A
 hFIAo6o+sI+Af3aJTXUxtE11/h7LDJeJh9TVuBgtfxtydvAr8emrm4inbSitNIdwLW0hMxhzgF1
 vDukfDpW14jAghmKA20CT0O4+9iZ8gcYVEMQdASVae6OaUr4DxUax0AuoIFKXHhliJZKpzelgfJ
 SrAyEcWXAgqSxzeghY/g2N1HbJFRJcerF6BzXf0UDA5pw2RGufvj6rmOVLtJhVRmvVMlpJ6RQqQ
 5clUSIat54OFxzr8ZJlXOxCeXNZxfj6QVrOLFZh77dZN/ufyE=
X-Received: by 2002:a05:6000:38d:b0:4a7:dcc2:a36f with SMTP id
 ffacd0b85a97d-4dd83afb6c6mr48377f8f.26.1796662509521; 
 Mon, 07 Dec 2026 08:55:09 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4dbf82ff3adsm4717316f8f.19.2026.12.07.08.55.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:55:09 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: simon.holesch@bshg.com, Fabio Estevam <festevam@gmail.com>,
 linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 Ye Li <ye.li@nxp.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 02/12] video: bridge: Add check_timing interface
Date: Mon,  7 Dec 2026 17:54:49 +0100
Message-ID: <20261207165503.1402830-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207165503.1402830-1-dario.binacchi@amarulasolutions.com>
References: <20261207165503.1402830-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michael Trimarchi <michael@amarulasolutions.com>

Add new interface check_timing to video bridge uclass. For bridge device
who may update timing needs to implement the callback. So host device can
sync the timing with the bridge.

Signed-off-by: Ye Li <ye.li@nxp.com>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

Changes in v4:
- Add the video_bridge_check_timing() stub for the builds without
  CONFIG_VIDEO_BRIDGE

 drivers/video/bridge/video-bridge-uclass.c | 10 +++++++++
 include/video_bridge.h                     | 26 ++++++++++++++++++++++
 2 files changed, 36 insertions(+)

diff --git a/drivers/video/bridge/video-bridge-uclass.c b/drivers/video/bridge/video-bridge-uclass.c
index 1b8aa12b9e88..599090141e4d 100644
--- a/drivers/video/bridge/video-bridge-uclass.c
+++ b/drivers/video/bridge/video-bridge-uclass.c
@@ -59,6 +59,16 @@ int video_bridge_check_attached(struct udevice *dev)
 	return ops->check_attached(dev);
 }
 
+int video_bridge_check_timing(struct udevice *dev, struct display_timing *timing)
+{
+	struct video_bridge_ops *ops = video_bridge_get_ops(dev);
+
+	if (ops->check_timing)
+		return ops->check_timing(dev, timing);
+
+	return 0;
+}
+
 int video_bridge_read_edid(struct udevice *dev, u8 *buf, int buf_size)
 {
 	struct video_bridge_ops *ops = video_bridge_get_ops(dev);
diff --git a/include/video_bridge.h b/include/video_bridge.h
index 00e9804565c2..5a5a71f0c944 100644
--- a/include/video_bridge.h
+++ b/include/video_bridge.h
@@ -44,6 +44,17 @@ struct video_bridge_ops {
 	 */
 	int (*check_attached)(struct udevice *dev);
 
+	/**
+	 * check_timing() - check if the timing need update after the bridge device attached
+	 *
+	 * This method is optional - if not provided then return 0
+	 *
+	 * @dev:	Device to check
+	 * @active:	The timing to be checked and updated
+	 * Return: 0 if OK, -ve on error
+	 */
+	int (*check_timing)(struct udevice *dev, struct display_timing *timing);
+
 	/**
 	 * set_backlight() - Set the backlight brightness
 	 *
@@ -112,6 +123,15 @@ int video_bridge_set_active(struct udevice *dev, bool active);
  */
 int video_bridge_check_attached(struct udevice *dev);
 
+/**
+ * check_timing() - check if the timing need update after the bridge device attached
+ *
+ * @dev:	Device to check
+ * @active:	The timing to be checked and updated
+ * Return: 0 if OK, -ve on error
+ */
+int video_bridge_check_timing(struct udevice *dev, struct display_timing *timing);
+
 /**
  * video_bridge_get_display_timing() - Get display timings from bridge.
  *
@@ -150,6 +170,12 @@ static inline int video_bridge_check_attached(struct udevice *dev)
 	return -ENOSYS;
 }
 
+static inline int video_bridge_check_timing(struct udevice *dev,
+					    struct display_timing *timing)
+{
+	return -ENOSYS;
+}
+
 static inline int video_bridge_get_display_timing(struct udevice *dev,
 						  struct display_timing *timing)
 {
-- 
2.43.0

