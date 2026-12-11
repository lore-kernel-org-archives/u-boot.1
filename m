Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90502606A699
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 16:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sJiaPcpK;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QIxsQIqa
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5E79780FF8;
	Fri, 11 Dec 2026 16:53:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UKYwED1UkDeh; Fri, 11 Dec 2026 16:53:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AA19D81010
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797008036;
	b=f6kKyzKEqRhl5x0pnGRZB67CwERNjgtuNFrY9QVaT9526AUiXtq8p5MeDgJmyZTecVpi
	 CTLJd3s7uW1NfyEtsU/o0or+/BC6uHu3xwOIDP2TCp76Irs9HgL1yPhNchiWoKRUPmhDq
	 +6BUm3QEC43aYc0HanLmw+AY7ea0841w3E6X9hd1WmEN1Cby9SJW+eLCkYRldt5Ed3+fI
	 BDyjHwPhWI0UaK+YSsZJRw7zonmHpNnWpjOh4jEcECUlSCxa46DN0+dSeoJO403O8Dc84
	 yQotv+RrU+f1Aa8zxVCeFXfzh8ULVzX3cMu9/R2lbDnWEgR0S15K7/9AI9UQgZHwcPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797008036;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mBh77bTHWytT1nkqwTKTE1E39YwLDR9jtghAbHQTWVg=;
	b=EJZ4kKPSanzEpkqCZVVDS/cZiRLVSkL8nQ9xFmjbwkFOnwqU5YTCXXnJbMZNyqz45zA/
	 wSkIkUO0qZx5QpDAqQYGhH4o48qfUnOMpcXrfBJbCLsbAo7+Lvc7ZFoql9poUO7sIWcvM
	 kfnO4oH/Xauvq8Q0nF6oORd/dUg3e+R+0XcPgNdPlQKkEtjM5Yyu0NkEIfhWsdiEnSFMM
	 e1y2DE6bBHOR7IehwCIV8kcK8ELtm3NTvJHySi+1x77CtKYwu6a8nLXeqqIT3GoFsd0j/
	 C2ES3EVz6Rbg5xuILDBOidZ0o7f0CIHI6pcorjzM/HFswR9W0UTZf84/5uPDs8GyWbA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797008036;
	bh=mBh77bTHWytT1nkqwTKTE1E39YwLDR9jtghAbHQTWVg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sJiaPcpKf6DPVJAVz3oGGI7mqfaaNwkOcm7KDs+hygfi9Dl8g9YU2vA/Kpn5bOMEN
	 ExVcGVYiH4lXp61JzM/XAq5IJwvVkjlJ25jJxqUuyET9sn/Z006ncIxtiCYXoj1Gkr
	 m4vmsWO6e28xp5UqRSAA/B5vpPgCdey3Kf3lDy4d8RaRa2LPObQOoRDdOFaolO9i1V
	 jc7EjEXxK1WvNVuVALlN0MQfHYOGLkg+Z4+Kv4OlVt0z2VEZdAFdp9hHpdUDRyidO1
	 BI9IqXaCgriluMp9Df+LvbVm/cfSl089tv6I3VueafQbp6OlulysoFuW/0J76cMd/X
	 b13SjBWV7L2SA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AA19D81010;
	Fri, 11 Dec 2026 16:53:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3B799762
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2DEFE40560
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DqBTWgUReJa5 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 16:53:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 65CBD40554
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2b; helo=mail-oo1-xc2b.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=QIxsQIqa
Received: from mail-oo1-xc2b.google.com (mail-oo1-xc2b.google.com
 [IPv6:2607:f8b0:4864:20::c2b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 65CBD40554
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:50 +0000 (UTC)
Received: by mail-oo1-xc2b.google.com with SMTP id
 006d021491bc7-716b58a4365so711953eaf.3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797008030; x=1797612830;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mBh77bTHWytT1nkqwTKTE1E39YwLDR9jtghAbHQTWVg=;
 b=QIxsQIqaCxJgwN6QaUj7eW8QzDOerQFH2ZVk3K4BUyxW2a006hmMQb1bXTZDJOD6r5
 /lfIIot5CJnXI/Im03ET7aa41cY9EYBUcQ/PPhyKDna/bwGOZdJQ5Ijg2XKgcLBkDBnP
 u8fOAIjUy6sjgu1+mrPHCfWDebjvHB5EV+vt+V8qMoH9ZLnN9ktLcqb820r5dSkrRJll
 XyzyY6gQ4OOMk4F0tHixXXMwMl8CupFVQBRCDWu/hah2M4Z4r52Nx37OJWJQTwQSUF9K
 +1bbBAjTie6JqeFvAWD47vRMjEp+EaN4yfZECJnAXkHXBXKpj4zzj7nd9bDbZV5RLU36
 J2vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797008030; x=1797612830;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mBh77bTHWytT1nkqwTKTE1E39YwLDR9jtghAbHQTWVg=;
 b=Q8zXINV1NF5CcwTrLOQ6DRgh2oBaDQOOex/f9yw0i/eWcIvWojvAy2SDYEa6Mu7oP/
 SSGAPay8qIuYN9iYcflW8zvCT615ffqjD3Z4dIqDx7BMdMzvGhZpx41AAxmeBP9A6/Gp
 Yln0v0BQeaU4DV+buvbcEVI+3JTcGKB1apK1gttqkHrfRtX+bWR256Fu5NiW/nFY4gGo
 qopZ2nt5M08Wb0JLWxiao3DiaKhmiAFQGX0HQbbgWAzgcFN3eYJIX2DB22IVcqWvUyJb
 HmcYJUe83lcdbnpNXr2CLFpqVeOKOmf1ohSSFhxBMCRPypCh0Q4qv4b4jTUd4Arr/U17
 iEtw==
X-Gm-Message-State: APuU4Z8MvkpiGECQOmWvCZ59fApFgg5TtJC6sCXNj+EX6rAYAM6T4kt4
 CWnWRJOp/6l1ySs8B68h0pypnrtzGcWUsz+ycyurskzG+ZL9zLhI3/VYy2R4KzdYgWY=
X-Gm-Gg: AZFdTZcjBOA77m43j4Fp6wO4ootml4mqu3EnHDDB9iLObyeVCHNOb/AIlUB1of1NraP
 zpdmhX15F6tcEDIxdi3SBtdNKqJ/usOdGGYmaQ2LxJSxWsJK3XiB2u8XrGod7TgAWUtL5VtHtQi
 KyTIjkc+CIIeCyQFayWp7ehSA56RCouHMIraqnEXJcZHdWbUc9YRSS7gI+eDVJ4rBiaNLINrsRs
 TyeWuAp2Xm8Nd6pB+gCMh8DYHNLrgWp1g+ZQ4JWi7wWNEXvjoit2dq+7ewHoxUqUfmMOWDsF3ny
 3BjUKfa1OGWcl2xJVy3OFqBDuZEORnM0I/VbmJRZOBmQRvUBfkKaqmGjwyzSjb7dKNQhjIZU/ry
 stEudmDynPVkCfEg1JItMw/e01NSxw5Kbl+zGb4zllrrlItzFZYuwU6uiIzIIcYWLL0Uz9hC6+1
 17eImtokZGn1tuqTevbA4hA5XqZN/S5J6wic8wFdub7Azf/H41JY2rxM00zkD9s4hXEBDkj7cVB
 XsTeS8vqRvhA6UoGxW2b+z++RcyoY7CgMuOWot6Z/Ah9Qa3uxHIIqZWlKDqVuAUyEgKtmQUmNjj
 GN9n6IzUtcEwYHfRaa8H4SSZzq+A3wCEf6ml4nvZOszGIS6N+/Af00k=
X-Received: by 2002:a05:6820:1793:b0:71a:f302:2629 with SMTP id
 006d021491bc7-71c4cef9efamr2520701eaf.15.1797008030075; 
 Fri, 11 Dec 2026 08:53:50 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:508b:5afc:8cc2:e618])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c507bcca3sm2137715eaf.9.2026.12.11.08.53.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 08:53:49 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Fri, 11 Dec 2026 10:51:52 -0600
Subject: [PATCH 2/8] watchdog: mediatek: add mediatek,mt7988-wdt compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mt7988-bpi-r4-v1-2-92c9dd8019d9@baylibre.com>
References: <20261211-mt7988-bpi-r4-v1-0-92c9dd8019d9@baylibre.com>
In-Reply-To: <20261211-mt7988-bpi-r4-v1-0-92c9dd8019d9@baylibre.com>
To: Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Tom Rini <trini@konsulko.com>, Stefan Roese <stefan.roese@mailbox.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Sam Shih <sam.shih@mediatek.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=813; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=rm6VaWBCmMmMCc3cWS1xrhybx6400Pmyf3n2vSAvnEE=; 
 b=owEBgwF8/pANAwAKAcLMIAH/AY/AAcsmYgBrHCp5fwzXFdbskvrGQBoEqF8syvPDD7f4W4HP5
 1a6D46IXceJAUkEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxwqeRYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AsukH+Jmw4omWt//vUYGxMggeT8Zc1Boc34R25wNNow/
 RFcB/Ohz8KMtytChefPzlSDCOKZIaqfKNl2ZLe2EtDUGhBVV0aqfFQoctmJpaS80zeCBxvOcXeO
 RuCTuOMxniqAgNzv5I6DKqdwM9ZJPD0gwk5vdOgu4gKiT/qDjLn2oIDqdID0N6yhYuP1rir9h25
 9USeFYy0ezBEi3z/W8EW3qsnSGdm7GtZrtiInHm4X3xOpw82gtSp0wk+vRca5pfCKXWnWfSvOtB
 1pzAPDRQM6oAkGDdVKW2mT8R2GL930AJbCIiiHPYgZ/eD6qWFn9yGLyqRVa9TbylNhEEBgBcbNA
 t/g==
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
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

Add the mediatek,mt7988-wdt compatible.

The upstream MT7988 devicetree lists this compatible without a
fallback, so the watchdog is not probed otherwise.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 drivers/watchdog/mtk_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/mtk_wdt.c b/drivers/watchdog/mtk_wdt.c
index 3c7e043c08e..27a79d855c3 100644
--- a/drivers/watchdog/mtk_wdt.c
+++ b/drivers/watchdog/mtk_wdt.c
@@ -145,6 +145,7 @@ static const struct udevice_id mtk_wdt_ids[] = {
 	{ .compatible = "mediatek,wdt"},
 	{ .compatible = "mediatek,mt6589-wdt"},
 	{ .compatible = "mediatek,mt7986-wdt" },
+	{ .compatible = "mediatek,mt7988-wdt" },
 	{ .compatible = "mediatek,mt8188-wdt" },
 	{ .compatible = "mediatek,mt8195-wdt" },
 	{}

-- 
2.53.0

