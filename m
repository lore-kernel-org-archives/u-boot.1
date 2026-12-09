Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D60F606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 09:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=brrqIu46;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ijuusu5Q
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1F5E5605DF;
	Wed,  9 Dec 2026 09:03:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CwQK-cPJjkNF; Wed,  9 Dec 2026 09:03:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4BEB26065A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796806994;
	b=aHK+xRujDyXMAnMYJyC8eF9OUhaTBktCHF2PElNz/BnWWuI1Fb9okKhkYD6ch/HkjEwT
	 YAK+UBTDR4wk6PRspw9WJjKlO/irV5nVVV5nuclr3ow5S/dq8Dqr4acVlZFgMy4vvMCzn
	 3xvwMoTE/6nKlLPHvKhAlW4rQ+YsO4K2GtMCk2qmqmoCkcSjhmR49fGPzYyuDKLtHaQbk
	 edVh+jTVCQKgyNOAvmsBhD2etbEY3fnPvN0wzgQyV2byhY1EuwUCBJ33ZVokDPDknsgj8
	 yW9PhjF85zgTJG+2dyq4H+pDC2OWwQ0K5MQzdgqns8L0+d4r7UZETWWDioMlbtiGNvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796806994;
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
	b=AF7jOG9GTem714ObzVR5thTGP92a5PYhT5mybuFlrV4xkIT2gRhu+5kD/n58mxL7tQu8
	 iSOWTPuUulmifvxw1+CJc8eJPlYYjgX/AfxsBuZcp4zyiyOm7imks1eHoKsbFRTR15TE1
	 JR2XPEr8gV0k7hdbeTgyqvmfBZNL5CU0IuLbr9Ia+9InPn7Gl0UQiAmTSTYEdPrcPqwf/
	 jz1nFrEKqxjWZNacBmc1CF0J8qp1qBoBBt9AMSeNQhhygTQAUVCEfBeBSoF+yv2bwNhFR
	 7krBY2oxvnVBTdX0J6XshD0hde74Aq3HSggjHajh7dC/+MwD/oGR/kzOuFdyIYN0Czg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796806994;
	bh=3dPJ5bw1p5lay9DZWTjvYq0exNpoxhJ+DtnQ0sjR/lQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=brrqIu46KtHaa46QrWDg29FXj/nDMX5bY4tiPrGgP6qVoPtT3JiAmmMnUxk2KeN1p
	 72aQfp2lWuRIw1IBWZwdfJald5amvKHQeq0tBTkduyquhLoyyOmAl3SfZa9eg7hgQA
	 g5KGIZRg5u83SGxIq0y621kwusHGWD1O4XqzlJL98sR9o8k82B9+MSW3l9wIiC//eh
	 5k9U4O7AL+YAr/7Fdg543KO1llSmoUeuCM8gkzWbrWmkDeu8WxJNROwnsVrJxMUMrc
	 1PlMESVxON4vp4PiMEDnWIGFXE+qHZSsaHwnQMt4CQ8fOK/FfeGMoA1V1JQoRfRAu0
	 QVARdVlMs7thA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4BEB26065A;
	Wed,  9 Dec 2026 09:03:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5A240325
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 404F840105
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w6fjBgFVrLhf for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 09:03:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 142E240076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Ijuusu5Q
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 142E240076
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:07 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bb6886d30aso5574715e9.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 01:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796806985; x=1797411785;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3dPJ5bw1p5lay9DZWTjvYq0exNpoxhJ+DtnQ0sjR/lQ=;
 b=Ijuusu5QxcuyxojSXY/bZ4ezISvKtfZ4v6PO/FVzxYJNr3EsC/ruylEO25+iiEMMUs
 C92ERb01VXKAg/vGvAauwAVtEBqhIJrMa0Fc88d2eRo3Q44DysaKh2FL3ixMTyMMVbEH
 L0qS1QwJ08bBEPMnHWwkzSymAn9zxYl3ha3EHu6u+8V/EfnmECdrbBV+R4eO8h2rCnlB
 HSZyfsq05biyvBtWqFYFRSWqyh/F3kMX8txi2pe9OVKC/Uus9DrxeTD9JIXFmZIQYnAk
 0axlw/YoIcG35dk0+AwLUb/71XaKAehh6Fb3FJ1N5RUec2tsIUvMhLt466QO2RwvMFYT
 EPIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796806985; x=1797411785;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3dPJ5bw1p5lay9DZWTjvYq0exNpoxhJ+DtnQ0sjR/lQ=;
 b=rj5xzJLKKvPtUdUxg7/rOoDJQnkxAhFQo/SyhBntQUdmronSA3Jr7DCgUvKwZWQQv4
 8qBxZZSoTwbGJX50YTcx+97YbETYEr8RA3d8318BPzN7kuwhS8uxBSqx6TEpEgVGeB9K
 uRp++HWAS7Nlp0cJn52R5yaCu0mC64gZ77ncHWhsRb9q4BhfJz3scZe7iI1dfQqXF8mp
 ooT9TeDIRWGPEYewXISgplb5pTpI67uxt8k+gAByrAtrQaE2Pc6BmKE/zFWWSPfTC0HF
 k7MkjbBbDIgRmCSLAGDwByLlW283vq6AeNn9oqLy9uv7HY6sVlHzR5Vf0s7J1slJf2ty
 oCIA==
X-Gm-Message-State: APuU4Z/mqcbJFkkUMrQ9frEkp4btdpwJrHr8cLcbHpm1itELNi6yag1M
 Oo/hF79ERJjvMXNlD7lXBnH28oEYBhO53F4tKgqmu02HbbER2nj7Wb+VghMzc2QkY+Y=
X-Gm-Gg: AZFdTZci+PIhP+KBoSpZeu2QpYII0S9iebKaM/M23gV35PllFgIRdHkjqakzRG3q/PE
 /aHFiSLvXePw+hlIEwnY6WcIQgoygNznfWUA3tDMdhO3KM5XmlCyGi1re92rMvpYoP+FxIqVf/l
 qC1iLa3UFsQ06L/Or6yydM1zThhdqizSECnm+VzcPDOowcUp7WPrVCrP1jbYYNXrCKmmqplxwlf
 O2nAi/ztVCeGH0O96vNNTII/VWJZGxdSa8/V8PcCtc6v6alDR/bkPodjUrHNzd8QZcyPeJLGYa5
 /FkmhGa7OJ6w3Ld2JQ1X2A7wbidQ3YTh3rRbzilefYg6fDy1pItI7aV70s3ET4vxDjlwPWPSQmv
 L+txz5CGUKPRykAM4Dda0yAIRVUQZiz+H4HEf8wrAqJ5b8HPSEFZbwL2W8HnsfcukLmbzCdFgmZ
 D7WVS3KQhwgXQWEAjQPhs/BemOoBfo7fNlw0HNtMc2J4S5G1G6KisP+E2MBDit4In1SNw2UQCzb
 GXEOG6dnd/FSJdJnsBK5X8Yg4bbBRg/Knyj5AHpTZ0QtqueSMRqaBKBa1LH6xPksTHspI2u8icA
 zzaVdhXwf9M0ILxvfTqW8W1OX0Rb/fgexnNEufo5quN1npfGYSiL6s/3APuenwbFs1hC14K0OS3
 tA86D3RYAhr6+FNu93YFuFiLde46WKOeaydTW0Q7Jj7IjX2dyCrZJ/lvDrAkhlEWFvGWDtv4OgB
 H4ZjfGhm9BKw==
X-Received: by 2002:a05:600c:548b:b0:4bb:db77:2a5f with SMTP id
 5b1f17b1804b1-4bc0ed3a0c7mr37379455e9.28.1796806985475; 
 Wed, 09 Dec 2026 01:03:05 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-f269-609e-a542-3b36.rev.sfr.net.
 [2a02:8434:7c41:c701:f269:609e:a542:3b36])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11d90bb9sm16011565e9.5.2026.12.09.01.03.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 01:03:05 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Wed, 09 Dec 2026 10:03:32 +0100
Subject: [PATCH v2 2/6] ufs: add a power mode change notify hook
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-k3-pico-itx-add-ufs-support-v2-2-e56f07aec547@baylibre.com>
References: <20261209-k3-pico-itx-add-ufs-support-v2-0-e56f07aec547@baylibre.com>
In-Reply-To: <20261209-k3-pico-itx-add-ufs-support-v2-0-e56f07aec547@baylibre.com>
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

