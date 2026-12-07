Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 591D5606A324
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BgdfVeF2;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ob+EVIzI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B4C6C81021;
	Mon,  7 Dec 2026 16:18:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dFLnRy_DQR1J; Mon,  7 Dec 2026 16:18:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E02FF80F55
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796660318;
	b=bnIEIjVmu1h/RDNlubmx7afyADSK3PPuQhRvuS3qVDvah+PX8P/LmI4g2yoksNjpDHAR
	 taT6LjP/gob7CfJcJjaDBgJD5xV8RinBRflSfj6IlwJguI9j2whARDGVZxNKnODK03Uuh
	 vf02Ej1am9+tyekEIlR7Abfm3HC2MCZMaY09ULvOVsvoCZUCyIvpeN2rx4vtkT1uiOYII
	 1WAAKw+y0VtaYM8996/iYzHBJKBQcvteIk1UJ/XKp6hSNiFn/w72WbgOw24czhT9NNgGb
	 EXUxIBN44ggRYdIsNIMDYqwwHIKCB3HWrTXG4S+qQ3EDjwkDWzNU/IvhoXV0yWKw7Kw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796660318;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=mpHWkXjFlCv0FKTbmNx6PWPy+EKY1uM1vVrku51hiB0=;
	b=RliWpja5y3HCxTUSly8OV38xFhMuWhwSiJFjmxIq45mCpPdg9XS3dGZiMCKceiPpGAM7
	 tUZC5ja9XHkWpuN9F+obT/xLy/gu0QXUI2SyCxqYHVLzg4gpuEZV28sqFhb1AGUI0cibd
	 bpg0yijwVmupdQ7dlFadR+1BIu1hYXlA7J+wUtOfX3sjpn9AKUQgD/1l1+5Tm35kF/LsG
	 ayO4kWuWRJmPlzYkx63y4eRaxyoOmlIfRttWpmyc5UcKsi9PEISj6HMK2fLQjja3ZP15F
	 MEs27W1Bw0inylAeySBftSkZ0TwvdFdJ3tAb3VZAQc6Pe6DH/KyZ/jPlJqioIAbScIQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796660318;
	bh=mpHWkXjFlCv0FKTbmNx6PWPy+EKY1uM1vVrku51hiB0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BgdfVeF2ObLev0Xo8sYu01/UC+mT+VrSAS/EdyuVbe5Igp4OsU9MhR6u469mG5w5l
	 TcP86RBxLhfrslpi8bNpxw/rsLZhUAma3kPiDzdSJYPM9q47qM8Lp3yGLC/IU57U+H
	 uG3v7ISCQibDie/t6fq0K9GkkpGz8IX/j+m5kRsFvLsQS78LuyYMgjEkWjFZ99yOAT
	 x0I9MRUWZCHd8t8TxZqtDVYn1jMv0SfCzHKMrAriyGkwPw0J4vHQEF9XC00giHphfg
	 XlZLlvAqC17MEfuqJuHiWI82fFlp6+AjtHWruRcQtY5mGHiGYGWnPdsuGC4hCaxjNN
	 2tn3EMf1bOBmg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E02FF80F55;
	Mon,  7 Dec 2026 16:18:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D107F372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:18:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B712C400B5
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:18:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bn5_ryZbUoZv for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:18:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 826F740085
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=Ob+EVIzI
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 826F740085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:18:31 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so37410385e9.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796660309; x=1797265109;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mpHWkXjFlCv0FKTbmNx6PWPy+EKY1uM1vVrku51hiB0=;
 b=Ob+EVIzIEBuYELNOaJUgfb2QSWdRPvY1SjPg/Nbo3YH94/EnrwETBmJLr+kA3EGiwz
 cDIkM7vvisKO0KiYpLT2tvMohm/8NCVZszrAxjkegpKeh9A/LR2wSswTf2vGWh73y2ae
 PQiSlJTSpgYYzJB0gy9tL1I6Cpf5WaVkmubN/vpwN0b3/EjnhY6lCoAEYKNnM5b/s4T0
 fZExJRRH88PQ3EZarV3k9tH1v51CS5YYDajulbAyZdZncUTQrGQZTk66msT//eIF7y4g
 aga9UMCAyqdVRjbgsfyBDYjuOSqzxaAH4eHQPgRpqvgsoVY0M4UsY/R1xT4zwWXMrQmF
 dpRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796660309; x=1797265109;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mpHWkXjFlCv0FKTbmNx6PWPy+EKY1uM1vVrku51hiB0=;
 b=bXf/DZfcBLXRiQWppxvM8ApWZvkv3+Gn2HMdIlgO8jDhUzvuO4//IPl0cWG/g4G4Ev
 7uNFgQ0wNpEn3L/VYQtRuQu07ikGKtshxwhwXZKGIx73peZsrtXkbPQkYBKZ25v6DzVa
 caSZ02O+G9v1FVUs+dTWgtZamuS/rwUwsO/VoLSj9UjSs1kk2pO3u0djMNJybPLe+uLs
 NqBxFoaeEQWGwf51Ka7hdMNSNOFAjnSrv6QW8tp1uytVUXENfYEVvVbhrbnt+/zo7qK2
 MgXdeDltC8qxGGEBlrxCTi5/LYOK1NdKaYDIEBxrFKv2tXVa4r/Ynmz03tP09H0rUze4
 uzZQ==
X-Gm-Message-State: APuU4Z9iUaiEo30wvN10osr3JMIHcjBA+kX/DaAhChsgQDpAQEAwdpou
 kaZpcZ/1hMQaX8qewuFxYpaxFyhTv6uRwMA8TNkbqapmmWEZntKk0BRaiSFapd2mJ8s=
X-Gm-Gg: AZFdTZfMwljoPE4auq+s7BPxn7ply9Uv8OtKl7lKlRH9MSk8BVa0VnzgNOkZlo8S2ZP
 UGJ/Jz45txMv0prKBgdAr0g4J1Txet6KvDcafFRyKoUyXWXpU/eXy1/u6W7ILOkIRzur+sBoHhG
 QmaKoTlevd6euX0ogVcBVxWvEfxxGBR66CEw5rq+RfHlwRcP/4VCAXbgsu6mipl4V1lXz1CZPD+
 UOfW0wanEhSN+SuCqOvdplCZl+57j/qNyc7jehszrnk3uxqwWY+8Y7ZvTf0IjXAKQfNaUX3i455
 9LqiQ7dPzfleWth5fNehx2N6yhCS3OWPKC9agYz6sid2mop00CZi4k4fvABogc5GPGsideLOsgb
 oGIw2v+0v0krPKhx/icfveQQXJ9jS9JaZDkiYthbNlQ3CPsctLumXyR+QjgvHgRbwXBVF3zMZg/
 d6LvxTx5pzlY0Z2Up2xR3GajMf99PH1fj0aSOA8uP07UOEp8uSBdgjNB4jxkTi49IxQ2ZLAtdCs
 ZlMslvJ0uVV3TB9acfIxapZCwCDB6/7xxYBzjNCos2zc3xXNzYCGnDvRKgC5xHhLMVf3HaX6a/V
 DRfsNy3aIS38ZU1HAfrhB7B02iF7500j5Vw5OfLeQPB9ktAl4DsSwyWbkfB8lE/8hScYBKYlYZa
 /U/CTmzYaAvePbyvo3B96KaJ3MRpCbEZaCS6DX6lJ8cjj
X-Received: by 2002:a05:600c:45c3:b0:4a3:59c9:a744 with SMTP id
 5b1f17b1804b1-4bbeb876ff4mr208645485e9.7.1796660309539; 
 Mon, 07 Dec 2026 08:18:29 -0800 (PST)
Received: from [192.168.1.103] ([2a01:e0a:a2f:12b0:658c:929e:76f5:3d64])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe06edeb7sm688344255e9.11.2026.12.07.08.18.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:18:29 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Mon, 07 Dec 2026 17:18:56 +0100
Subject: [PATCH 2/6] ufs: add a power mode change notify hook
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-k3-pico-itx-add-ufs-support-v1-2-d806b6d2db00@baylibre.com>
References: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
In-Reply-To: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>
Cc: Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Julien Stephan <jstephan@baylibre.com>
X-Mailer: b4 0.16.0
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

Some host controllers need vendor specific configuration around the
power mode change, e.g. to tune the PHY before switching to HS mode
and to wait for its PLL to relock afterwards.

Add a pwr_change_notify() op, called with PRE_CHANGE before the PA
attributes are programmed and with POST_CHANGE once the UIC power mode
change succeeded. This mirrors the pwr_change_notify() variant op of
the Linux UFS core, introduced in commit 7eb584db73be ("ufs: refactor
configuring power mode").

Unlike Linux, which ignores the POST_CHANGE return value, an error
from either call fails the power mode change. Linux keeps the link
under runtime error handling and can recover later, while U-Boot
configures the power mode once at probe: if the host could not
complete its post change sequence (e.g. the PHY PLL did not relock),
the link is unusable and it is better to fail the probe right away
than on the first transfer.

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 drivers/ufs/ufs-uclass.c | 14 ++++++++++++++
 drivers/ufs/ufs.h        | 13 +++++++++++++
 2 files changed, 27 insertions(+)

diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index 2ca4fb2a020..c2306075d7b 100644
--- a/drivers/ufs/ufs-uclass.c
+++ b/drivers/ufs/ufs-uclass.c
@@ -2031,6 +2031,13 @@ static int ufshcd_change_power_mode(struct ufs_hba *hba,
 		return 0;
 	}
 
+	ret = ufshcd_ops_pwr_change_notify(hba, PRE_CHANGE, pwr_mode);
+	if (ret) {
+		dev_err(hba->dev, "%s: pre power mode change notify failed %d\n",
+			__func__, ret);
+		return ret;
+	}
+
 	/*
 	 * Configure attributes for power mode change with below.
 	 * - PA_RXGEAR, PA_ACTIVERXDATALANES, PA_RXTERMINATION,
@@ -2070,6 +2077,13 @@ static int ufshcd_change_power_mode(struct ufs_hba *hba,
 		return ret;
 	}
 
+	ret = ufshcd_ops_pwr_change_notify(hba, POST_CHANGE, pwr_mode);
+	if (ret) {
+		dev_err(hba->dev, "%s: post power mode change notify failed %d\n",
+			__func__, ret);
+		return ret;
+	}
+
 	/* Copy new Power Mode to power info */
 	memcpy(&hba->pwr_info, pwr_mode, sizeof(struct ufs_pa_layer_attr));
 
diff --git a/drivers/ufs/ufs.h b/drivers/ufs/ufs.h
index 9f55735602b..e303eef5237 100644
--- a/drivers/ufs/ufs.h
+++ b/drivers/ufs/ufs.h
@@ -529,6 +529,9 @@ struct ufs_hba_ops {
 				 enum ufs_notify_change_status);
 	int (*link_startup_notify)(struct ufs_hba *hba,
 				   enum ufs_notify_change_status);
+	int (*pwr_change_notify)(struct ufs_hba *hba,
+				 enum ufs_notify_change_status status,
+				 struct ufs_pa_layer_attr *pwr_mode);
 	int (*phy_initialization)(struct ufs_hba *hba);
 	int (*device_reset)(struct ufs_hba *hba);
 };
@@ -759,6 +762,16 @@ static inline int ufshcd_ops_link_startup_notify(struct ufs_hba *hba,
 	return 0;
 }
 
+static inline int ufshcd_ops_pwr_change_notify(struct ufs_hba *hba,
+					       enum ufs_notify_change_status status,
+					       struct ufs_pa_layer_attr *pwr_mode)
+{
+	if (hba->ops && hba->ops->pwr_change_notify)
+		return hba->ops->pwr_change_notify(hba, status, pwr_mode);
+
+	return 0;
+}
+
 static inline int ufshcd_ops_phy_initialization(struct ufs_hba *hba)
 {
 	if (hba->ops && hba->ops->phy_initialization)

-- 
2.56.0

