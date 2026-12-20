Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC51606A31A
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 16:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iy8e7LLi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3ZkqRuW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 074C6606EF;
	Sun, 20 Dec 2026 16:50:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ziIYyUkgCngJ; Sun, 20 Dec 2026 16:50:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 585A3606A3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797785422;
	b=AfwFhfDWDOvUVTjwj+xSjZeDAonDPptRpPRoy1x1hT7qdJb4h7nohDos1xStpJiR5wPw
	 jnGq31CZ0Kew2x35tFcuiFqxl33xRHsNyC8+p7CtT/tZvui993pLXhNTR/Ev6eF8w0F7J
	 AyT/kfyv9/d8qf/tDO7Rh7MueGtiv41iJOahYIWSbu03SLQiQVMGkcZiI9eHtKIsI8APP
	 7qMIzKmaUpAVwkL6MLxs2Jj4GtMQEbzAvrAVBFnUQQtrSeX6ojGbBOGe8xlnZvMo+yK70
	 oJ9nZlQ8MNTIoJ8v7K2uIQNCIbCIyh3CsW2wEy5FJ1WxbN/G73BKCxgzTYi3PeTa3Rw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797785422;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:X-Change-ID:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=X4Sg6Z5ro3y6lKObDczr4QqTaTwkUYgeoftXyNnrAJI=;
	b=MOAG9GgK4zyr3Yj3BTYy/Sk5GBizNP2ehe0E6PBi2ulFhm9kEUjwDTju8ngtOCiOlbeG
	 BInBwC7ndxJ1pSduHylb4fD1XqFEGCr50A9G0stlZNrJ49QitactDIiXLfNo83ZnVAIxn
	 26oO2ad9TEiKUwiTNyaMYZH4atbyIvZKcMrIDqBcTAO5oHJb8hSSKPiC8ck748365aUiO
	 Eu4al7SbER0XJqV1Sg64vagPhUqhGNJgChmFo1Eq93HSiIG7+Txo5D0Of01BhJ5oLo2DX
	 Nxcoh9cN7Zo+Jp7AFJfcm2d1g06+Fw1wmR5ms8vqK6BVX4oT1Vh+cYiplRDBx+U5S0A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797785422;
	bh=X4Sg6Z5ro3y6lKObDczr4QqTaTwkUYgeoftXyNnrAJI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=iy8e7LLitdnoykH0jz14PFaSyWiIv79Ese/CRmBWqI1GMTYWZWQ5sP55Unqsp+mEB
	 HL9iXhe1lOJOe5XwTrRbqDjq73mnl2I4mfo6CUZrHbieyFPJEN3rbq5roF8SjFRnS/
	 7mhmBaQ6lS2D1bdD/Y7MC8FPeBnBp4HPAmaTP77YV9f4CwrG7UkNc1XzO+j2R3chwk
	 oe3UuLn3cc9rWpj64N/RrpHnSz/2ueZtrjD6Ffu0/cN0KUZ2RWLfELukc1k8vSn+4s
	 7Gzn6UMkg2eYiyOIhVgHKADzQi4ncq4Ffe1zfWPRXhQRXLXkYnu8ergPUpKjpeJOgq
	 qtlJIqY2nQltg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 585A3606A3;
	Sun, 20 Dec 2026 16:50:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 96F981A6
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 02:00:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 882D640087
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 02:00:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WblrJvXW05Ke for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 02:00:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6C21440073
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1334; helo=mail-dy1-x1334.google.com;
 envelope-from=sycamoremoon376@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=U3ZkqRuW
Received: from mail-dy1-x1334.google.com (mail-dy1-x1334.google.com
 [IPv6:2607:f8b0:4864:20::1334])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6C21440073
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 02:00:13 +0000 (UTC)
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-386ab9ab619so5634139eec.1
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 18:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797732012; x=1798336812;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=X4Sg6Z5ro3y6lKObDczr4QqTaTwkUYgeoftXyNnrAJI=;
 b=U3ZkqRuWPqmHzJWa+Z0cjc2R5YxrdmHqWt7H2S0NI9nihSVjQ5HdE/jkaRwTIZ3tWc
 Fowmnb+YspywBcVpaRuPCkFOEiuylBJCUw0zYSijbiL8tL5hg1jQB5a9H/s5nh0vJEXR
 2cS7IIgrQwKT73y60FJU+B0TB8yvcdndVcKkQ419PI9TzCBu/Vf1YStXAc1SdG+oBHF4
 Rez8Yc5iECCJ6OkrIYi4reLf+cFCxT5r113xxs6ZJAub1enk+4EADwt+ya/jk43fOiYA
 cII2Rq39jl25KvCnxELVk/f07015q8sDHol7Y+//evyqZG1DTDnQ6K9tzbHl/DxSHQ8J
 C6cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797732012; x=1798336812;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=X4Sg6Z5ro3y6lKObDczr4QqTaTwkUYgeoftXyNnrAJI=;
 b=S9KYhkkQh8oOOs/X7o78uULfCdoYZKF6iKNDv7kHnHONiXVrsG010ZqepScuDJJ2o5
 BQpyh9BF3z2F3qH38Xyf9II6wIBOFY08hqbfWl9QIhx8WzQ6p6NN+RH9lCxwQWCuPE4k
 F3yRQVXeBq98UitufnKgwNSpnfyFqVLmlkuYwpdanzqE+3Us4+CnMITZDzXNjnG0YeI5
 3pgPW4eJYZKW2PxrbPZVCfrX4fTpmu3krAiMUa6LSdWd1INSFtfNnhjOv3f27+tyn9qL
 PpQWXLnhcwsD6RRYGDWth3VDgvQFObxCzKRyg2Ov2bbR+9EsCP2RRUDQhhr0rqMVBocO
 WHAA==
X-Forwarded-Encrypted: i=1;
 AL+hErEZ8iQW0mwRFdA1/J96Az/wzGCHTtS2Hk7rtGZVIyaGXhiEY+5HMZm/jx0QLNvlq7zeXYBp6RI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEqEhbQnAX7MpfdYlnjGrRoIAObliF9L/WShYp3wF8m99pSaOQC
 nKEjEOJ3wVVeSAXK/VdMaChATiOerbi2qtcXVibgtQDH0ht+Pkms0ULS
X-Gm-Gg: AZFdTZcPipAw9eUtfJZOm6/h/LHtIb+ttD4soWCNpGdPvNVcWZ1Cr/R3UqhdCTJ0GyS
 vumLWRep/o5bLw/lK6VJsnc/O3QfE8G+iON+aSnf9mmZszpOKRbAqAOTVgErabxdPp6HJOiG04j
 u3ZIDCtY3fhWE1W2PloqSvXqNWrHDo9kwgidj2A9d0L4GBYSF6VoZifo09KakiQ9BxYNhM2s9mw
 W+QvUVj8sqBHGwFce86V6ULtgQ//ZWpeeWfKUBb2Oq7TVDAsMK+4sv1GPnMgH0uXfjrHaX0ZhOg
 075XMjD4gJQSkuOClBUIp4rnE6rDsuKLqNgHbKGj/y7OZQHsXOXssvdzkYiBnO3WM3H+eqhp7nh
 ah41A7ACdh6tuy4EZNDP6WZC2isO89zy7/QJN06S8oPX3G3nZjG5j7kk4BeYlWWAv5eMvbKOxKQ
 0a1TfeSp6T94FhB6gX/ctv5PKbpExp6GRkN6TBhYdPPCProy8rju1ypDI4N3n7otIEbHp7u++OL
 CpZBhrDN0HnDoM52tSsVVStpTtb53LXsy04327uiKq7EpfGqfjHD8WcizrJwq3wd4/GNwQ3F9kC
 KvMqDt1GDJkvfqk4QWJIcurowXoHIod5tnoAg8pkWuyRnwu4y3+0gw==
X-Received: by 2002:a05:7301:5f82:b0:376:19bd:2af9 with SMTP id
 5a478bee46e88-38a9cf5cefbmr4662449eec.5.1797732012022; 
 Sat, 19 Dec 2026 18:00:12 -0800 (PST)
Received: from morise.home ([20.89.104.82]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a99fea2bcsm10683216eec.3.2026.12.19.18.00.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 18:00:11 -0800 (PST)
From: Zixian Zeng <sycamoremoon376@gmail.com>
To: Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Aswath Govindraju <a-govindraju@ti.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, u-boot@lists.u-boot-project.org
Cc: Zixian Zeng <sycamoremoon376@gmail.com>, Peng Fan <peng.fan@nxp.com>,
 Tom Rini <trini@konsulko.com>
Subject: [PATCH v3] mmc: core: disable UHS for forced non-UHS speed modes
Date: Sun, 20 Dec 2026 09:09:59 +0800
Message-ID: <20261220-mmc-uhs-user-speed-v3-1-798979c5b757@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261217-mmc-uhs-user-speed-ffa253466a7a
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797727739; l=4794;
 i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id;
 bh=5abGMNbYFvR4OvLCvW9uXXjDicD/dlDOPs6bMuHOMAU=;
 b=Z/YV4k/CDwDEi5IMcgsQvGiQK9CeICF3qWj6w5BA2sagOOlWynP7KXU9X5j+t6gk9BT8HK+ro
 Wg7AaFXmD5gDep5iZCelvCPhHTSdLm5ZtaXV9RFE3Dcs+VMyg7hMmZr
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519;
 pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 16:49:59 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When CONFIG_MMC_SPEED_MODE_SET is enabled, mmc_start_init() restricts
the allowed modes in mmc->host_caps, but mmc_get_op_cond() still uses
mmc->cfg->host_caps to decide whether UHS can be enabled. For a forced
non-UHS mode this can request 1.8V signaling and issue CMD11, leaving
the card in UHS SDR25/SDR12 at 1.8V while the host runs SD_HS or legacy
timing.

UHS negotiation must follow the modes allowed for the current
initialization rather than the controller's static capabilities.

This fixes the case where the card is at 3.3V when initialization runs.
A card already at 1.8V on a board that cannot cut card power still
goes through the warm reset path in mmc_startup(); that is still open.

Fixes: 19f7a34a4642 ("mmc: Add support for enumerating MMC card in a given mode using mmc command")
Suggested-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Reviewed-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
---
This patch fixes UHS initialization when a non-UHS speed mode is forced
through CONFIG_MMC_SPEED_MODE_SET.

When a non-UHS mode is selected, mmc_start_init() filters
mmc->host_caps accordingly, but mmc_get_op_cond() still uses
mmc->cfg->host_caps to decide whether to request 1.8V signaling. As a
result, CMD11 can be issued and the card switched to 1.8V even though
the requested mode expects 3.3V signaling.

This issue was observed while debugging UHS mode selection on a Banana
Pi F3 (K1) board: forcing SD HS still triggered 1.8V signaling, which
made the mode selection fail. The fix disables UHS negotiation only when
user_speed_mode explicitly selects a non-UHS mode, preserving the
existing behavior for boards that call mmc_get_op_cond() directly
without mmc_start_init().

Changes in v3:
- Add Suggested-by and Fixes tags.
- Clarify the failure mode and the scope of the fix in the commit
  message suggested by Tanmay.
- Link to v2: https://patch.msgid.link/20261219-mmc-uhs-user-speed-v2-1-a199c0d27298@gmail.com

Changes in v2:
- Move host_caps initialization and user_speed_mode filtering into
  mmc_get_op_cond() and use supports_uhs(mmc->host_caps),
  suggested by Tanmay.
- Link to v1: https://patch.msgid.link/20261217-mmc-uhs-user-speed-v1-1-7733999ddc9f@gmail.com
---
 drivers/mmc/mmc.c | 54 +++++++++++++++++++++++++++++-------------------------
 1 file changed, 29 insertions(+), 25 deletions(-)

diff --git a/drivers/mmc/mmc.c b/drivers/mmc/mmc.c
index f9110c365fb..2fb477b31b1 100644
--- a/drivers/mmc/mmc.c
+++ b/drivers/mmc/mmc.c
@@ -2970,12 +2970,40 @@ static int mmc_power_cycle(struct mmc *mmc)
 
 int mmc_get_op_cond(struct mmc *mmc, bool quiet)
 {
-	bool uhs_en = supports_uhs(mmc->cfg->host_caps);
+	bool uhs_en;
 	int err;
 
 	if (mmc->has_init)
 		return 0;
 
+	/*
+	 * all hosts are capable of 1 bit bus-width and able to use the legacy
+	 * timings.
+	 */
+	mmc->host_caps = mmc->cfg->host_caps | MMC_CAP(MMC_LEGACY) |
+			 MMC_MODE_1BIT;
+
+	if (IS_ENABLED(CONFIG_MMC_SPEED_MODE_SET)) {
+		if (mmc->user_speed_mode != MMC_MODES_END) {
+			int i;
+
+			/* set host caps */
+			if (mmc->host_caps & MMC_CAP(mmc->user_speed_mode)) {
+				/* Remove all existing speed capabilities */
+				for (i = MMC_LEGACY; i < MMC_MODES_END; i++)
+					mmc->host_caps &= ~MMC_CAP(i);
+				mmc->host_caps |= (MMC_CAP(mmc->user_speed_mode)
+						   | MMC_CAP(MMC_LEGACY) |
+						   MMC_MODE_1BIT);
+			} else {
+				log_err("bus_mode requested is not supported\n");
+				return -EINVAL;
+			}
+		}
+	}
+
+	uhs_en = supports_uhs(mmc->host_caps);
+
 	err = mmc_power_init(mmc);
 	if (err)
 		return err;
@@ -3062,30 +3090,6 @@ int mmc_start_init(struct mmc *mmc)
 	bool no_card;
 	int err = 0;
 
-	/*
-	 * all hosts are capable of 1 bit bus-width and able to use the legacy
-	 * timings.
-	 */
-	mmc->host_caps = mmc->cfg->host_caps | MMC_CAP(MMC_LEGACY) |
-			 MMC_MODE_1BIT;
-
-	if (IS_ENABLED(CONFIG_MMC_SPEED_MODE_SET)) {
-		if (mmc->user_speed_mode != MMC_MODES_END) {
-			int i;
-			/* set host caps */
-			if (mmc->host_caps & MMC_CAP(mmc->user_speed_mode)) {
-				/* Remove all existing speed capabilities */
-				for (i = MMC_LEGACY; i < MMC_MODES_END; i++)
-					mmc->host_caps &= ~MMC_CAP(i);
-				mmc->host_caps |= (MMC_CAP(mmc->user_speed_mode)
-						   | MMC_CAP(MMC_LEGACY) |
-						   MMC_MODE_1BIT);
-			} else {
-				log_err("bus_mode requested is not supported\n");
-				return -EINVAL;
-			}
-		}
-	}
 #if CONFIG_IS_ENABLED(DM_MMC)
 	mmc_deferred_probe(mmc);
 #endif

---
base-commit: 42680af8d15bb49201b298ab5f62058051c13083
change-id: 20261217-mmc-uhs-user-speed-ffa253466a7a

Best regards,
--  
Zixian Zeng <sycamoremoon376@gmail.com>

