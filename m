Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF02606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 10:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=1N+D/kFR;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fcYHy7uG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EF8CE605D4;
	Fri, 11 Dec 2026 10:11:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w-6xTsiaVOCB; Fri, 11 Dec 2026 10:11:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 393E260627
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796983898;
	b=UIlw1EHhgF6fOCjogHi7m9n4uXpKn6/Z01FYzHDap9jHVjVY8XndK+iCA+TYHI9vm2tw
	 hlWppdRIoF+J1PtFMliqHhEEwW7XTx0NlQswllmBlkWIAfGjaO5Xu2LViPq4sYnMI+CPs
	 BBAanF6ifajv73XyDveTFk3sYsZT5R1hncftSifCrGCJ1u+S0EiubBsFAD/b1GRXYkuBX
	 W4UDBJ2F9mbLzfwtGyDKKDtOyD8I+nbL0mDVfr6P2P7kGnpp/s0dYpSAWW9XJzla9cHNK
	 5t76gNKHYL90IbIQEP0ZweV23/e0T3Q7iziMJCapxm0nOrXAhtVSB4MaahacNMwTAFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796983898;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=3dPJ5bw1p5lay9DZWTjvYq0exNpoxhJ+DtnQ0sjR/lQ=;
	b=AePrLvzAgGi9PxgNhLPauhIkvhbGmo1Vf9RRxKEZSafPWiTRi5EEe2p0YeD/KZsM9T8N
	 4NxEsrZjYwgd0wC3EtW6pzWaWeyAQrYqziNb3NGCsWhbjHZPZbNaMxg1KBKosaWEcLf5Q
	 0Tl6lF27ZsKqmXKyo17wXUxd4pf0LmH125cN1fyj83A5gO2gcdy7m/UjDq2kWnLovcJVi
	 /frpLY6NNmTQ7Y4RP6/1/I6fiSvw8UOqGs8kP+QQgJcJBTAfFsEDQZAXdyoUa8ob9LLul
	 Bjo/M3xzECM8Kik00Yrx9WJZl2cypDfIBLUxuNfgZT7WoGExSq+pPhVpUvYmAYNlPOQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796983898;
	bh=3dPJ5bw1p5lay9DZWTjvYq0exNpoxhJ+DtnQ0sjR/lQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1N+D/kFROOI0/Ai9ziVkLlYDHccVpllDlyOfXjrkKTkg44iE3Itu96M2fqkvO17XT
	 2ueXRC1Ck/tJrFyq9plGGpc+pYonjO/XGez/x+s0Ln+nfOVF6nYOEF3uJpDUvTxByJ
	 r1ii02eKseNYDs04IrTHPksr5qc39a2q9JQtoQT5L4MN9EHIrRLC0TuumFdY6sfO9U
	 3jx081gu+goEjqKwR3vwE2/jVvRBq66bm4EbcRxcMQYKNPv9Q+GoaaeHxO3OlcHvfR
	 mZL37iXuHO1kd8UFSDHPcseXyon1hGKIwFnkjARwnkWLwLBYmkmrBDzWtLi4dpNWMX
	 aiXH9HvLH8scQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 393E260627;
	Fri, 11 Dec 2026 10:11:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 995A5372
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:11:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7EF06805CF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:11:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id juBT2cgLHqJW for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 10:11:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8030F80E23
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=fcYHy7uG
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8030F80E23
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:11:32 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so459317f8f.3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796983891; x=1797588691;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3dPJ5bw1p5lay9DZWTjvYq0exNpoxhJ+DtnQ0sjR/lQ=;
 b=fcYHy7uGAq7hVZMuRyFRqKoZr122xF9Zs1mkRqeS26QVohL702N2gApK35MVQZVoRh
 R4h8uYuQT32B2D0txybiwvDfJVqwHMnUxnvcCxcrR2Q7ucV8gIYpPRDwEGRhZdOzGNVc
 iOco784pCkvM4UNoMw7Jjy+oG4DFyrY0Ax92RjfwWcrViw+/AKElw4OxAz0Ru6zS+301
 +UPeqFG/KBMlYXzUkqHrYOEFZ5QMR/o+9pa63/SvbTiU90qe93TQqI4PeSSvduI/ofR9
 O5xzVA6zvBsEBPUWwRNmbnCsU4b0hPZeIXhLEUX2MpCbg1fhIt9uk02YO4fZgns2T1Kw
 /GlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796983891; x=1797588691;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3dPJ5bw1p5lay9DZWTjvYq0exNpoxhJ+DtnQ0sjR/lQ=;
 b=KTvBZUbm9SwJOx6Jr4bjvCeGXkSlsxFIc60Lhf38QBGJVUv48kS3SLjb4myVtp04P5
 MttrvwJbZD58ZVrcRAq0NkbU1B9LsCP5qwrZItUb+N1HLRBZQ3yMyP3ar8cvF5EvSBhl
 GJX3iSlXBh7udTR6ADgVraJPDhDh/sm1wBZEFcBhHeMv2bPdu94lrD6fe1EuSVd+j/nX
 4PfTWqJ2315z6R3KfQW4jRpLgVp2dgV63SD/XoP+7vWR2+fv/2t4ucFvqv1YF19i6xId
 A/tBiRxOtFe5KsiVxbipZeah7gyemo/eON+lQa9xJCkaW86PCTqcFiRytNuG/TmMod0O
 YCIQ==
X-Gm-Message-State: AB4q+uFoWdfPizwpMGYjJRfpOHr064OgWvVi/Y2fcJZrgnc7zUY69yef
 iJSbTqefbTuUld8YG80YNfSVxszP51fE+mnj/B3RuSNIpVpZI5GbGxDJB7TkVfbVpIY=
X-Gm-Gg: AZFdTZd9OYESvVuLCCg68UGxx6VCwstOxkQgsbpFypJPRjcLsl09uSa/F7wQbn2e3pa
 TvgQaq+IpUjcrlLPJZWlsT0SpGmtA8nkWGq4+bp4iDb4D8z1CARwzoQbmHuAb+AU30MF8Ry2f9M
 JBs2HMP/pqqWanBvmY/jZI6UDl9FfDufFOVJSFlPsv2uaTg5cbg5F22265CehrhI5sCFpKpIYjE
 MuJBZobjODJGb4ON6q5xtIbr+m1ScblYVVA8cdv/avYzNaBsgDXR0BhYkJbkGoxIxiM8HvqZhqf
 yfif0cB5JHWP59QPVQDtfq1+SWb64e3rUa1URx71TysjrrJDnKXEIy45VbcChZ0XTLXk/4CFPlz
 joanRWL8f32id3LI49irSKPjm1fSt0nYBLxIqRDeaVB55eBc4Mbf2jO6tL9YUtNJ9anTF/nompe
 1KAkSpr7AxPMo2x43z+WJj1vzIfRwR+XufPVE9jABVCfIhc6R6L60oKuJc6Vk6kyZRMowaaF4E5
 uvuK+UekiV1bs/8cXaN44TXFfrLZXR5l0vxGfpo0LzcvpZhVEJm92q5Qh8f95XNijpsC0W602Ax
 pDx9B23TtF49dbxbTFDnBrN1ea3gOu8I4I8P5E1lT/EOITsl9I+zYU3WR2VXYuLIAYjx1YjAxRE
 UV5pdTbmbRRk3mrPz0QEQN4XGMhRM0rFo7ZB99r/ADEZRtl12m4HBN+4ofAUGGb3sfRNWcRZdXB
 lsAtlrU0gTtu8mre6okOX9+vWS0wlbqNk=
X-Received: by 2002:adf:e19c:0:b0:48b:1296:52ec with SMTP id
 ffacd0b85a97d-4e33ddecda8mr3397583f8f.18.1796983891272; 
 Fri, 11 Dec 2026 02:11:31 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3f7dc4089sm1268727f8f.42.2026.12.11.02.11.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:11:30 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Fri, 11 Dec 2026 11:11:29 +0100
Subject: [PATCH v3 2/6] ufs: add a power mode change notify hook
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-k3-pico-itx-add-ufs-support-v3-2-5623243c47e6@baylibre.com>
References: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
In-Reply-To: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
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
 Julien Stephan <jstephan@baylibre.com>, 
 Guillaume La Roque <glaroque@baylibre.com>, 
 Trevor Gamblin <tgamblin@baylibre.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Tested-by: Guillaume La Roque <glaroque@baylibre.com>
Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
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
2.56.1

