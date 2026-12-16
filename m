Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFDC9606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Hegljozp;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kSvNZr9U
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 96A7D4115C;
	Wed, 16 Dec 2026 11:34:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8c7ZApGBf4Cs; Wed, 16 Dec 2026 11:34:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6FFA54114F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420863;
	b=OrL59FHvEtSExW+i6nSc1pn8CGS7skZnyI5Vn+OL0bygZxAdKgPd51QG3soUYM8tl9dt
	 IC3ZUGUkJJmqGZQP1IqZa7Mr0VmOyc927BhHudPKYxOM77KwsLhTlhdrDbWCENHDqNKlC
	 gLbQjwQCIMtA4bgb1gQ5pJZhWoomP5s+0Tg4yAausi60tkzGraY/Tfi5Zm7i4Xr3ifo89
	 eFhL/PXcjff747kbkRVmHKGzFNfEAOR/mz8cPtDF3KE9KdEXxFZpli32YNHjcY0EYlztx
	 4lyLv9ZPNx5Jh3tOx+DxGjt/fQp04Y3J/rG2cWCSbWdwIBdwgFQlmyaF4Q8Slvmii5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420863;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=2fG+2YF3dG0VQRcJzXYrmseRICyePMR1BhvbD5VTzBA=;
	b=DhRGmP+TeCBsaAyGqEK5Z6yW22J9S2sVitdnP0/uch0DNKPrXzq91kKnPb99gXM0cvZp
	 76WhaCoqSqyq4nueDxoc9s+0lv7jRNS0Z6/aMpOJ2pbenLvy4Zsu3NkjdACVhL1rtoOQQ
	 okM61gHaPcuEHrrKcXo6hGgJfIfmibR7b30cLF9z11J1bjC36wi/lWAt1nbAq0k2crL+8
	 IDDE+2hbGK7o8jsEXQTLijL9xuudJDlbTGePsmVVYFBeeTG/k3FJ6lvboxNRshdf0gbjG
	 ngWHigJb0An1Ukq6dzgUnVXk/34QbZvaDulbKmOtFZUlTEvTUM6riF+KJtt9qjhhPng==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420863;
	bh=2fG+2YF3dG0VQRcJzXYrmseRICyePMR1BhvbD5VTzBA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Hegljozpyt7OybMHS3jQPuUAYHH2GEDJoAAML6OaNd+3KAOJoPVk8f5Skj1wbgbsl
	 hTRFZi6qczQ9dFq5it22Fu7/dwkj/LIZkqPMhJgNF5AWQkq4/2CU4wCV26hudDrNwd
	 zzkMRDxCuDpnnaLYWEzt7hDbrFo/tGlRsNssHWJS6QIFFAK75E5K0/Nce4Agp62kDj
	 NLyDW0wAN04JZIHh2Soua2j96MvOO6qd1yvUwhvroaXLN01W52HixR9C20cSr5eBfE
	 6lFbBWhhaqH2yfjCpwAe21vvsgfKVMDR8NyRntsN/XH/+4b1XXKichrhzeZteD8D3m
	 BOxx5sRkZIUeA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6FFA54114F;
	Wed, 16 Dec 2026 11:34:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 48ECB111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:02:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2F2F060E3E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:02:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eF3J1Oeredd2 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:02:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 495C160AEA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52a; helo=mail-ed1-x52a.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=kSvNZr9U
Received: from mail-ed1-x52a.google.com (mail-ed1-x52a.google.com
 [IPv6:2a00:1450:4864:20::52a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 495C160AEA
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:02:33 +0000 (UTC)
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-6bb06dc1ffcso258899a12.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415352; x=1798020152;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2fG+2YF3dG0VQRcJzXYrmseRICyePMR1BhvbD5VTzBA=;
 b=kSvNZr9Uplbmsya/418sRmk2fgCJsonmQvIrfPxW8ePGzN4mbC0VXNvB1ab3Nzz7C3
 leI14+oyPcuJHpRbBZwSWusQMO18kDe1W85xN9ltMD4LzwBVfkrQeJ0cuy2P2OjNg2SQ
 A0+tmYxweh4zdIPqFcY42LXgRd40F+DPF1YjqfmJtkN5+HbkvtQSfEQ6VyY73VIEllhe
 edqz4/UQtxKuAYluiJ6M+yg5G5VAcenRf0pgjOVXBbOmt1kvWHHsMgy2OId6i1/KeyIl
 JrqWzG48+YU69BGnB13x9mMQnTyRJoa4ZvjNY6djR1v1CGNigOIR52NHjMSqMj/n3oyg
 syhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415352; x=1798020152;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2fG+2YF3dG0VQRcJzXYrmseRICyePMR1BhvbD5VTzBA=;
 b=XWCCAuRcUaeZbNKuTcTIC7/6sLnXvGjIcSq2m/qcsWi6ySbzf0UWZ7gstr8d6wBrzo
 tMGs0k7Xq1uDmURTrBnFYwJbNO+uhjqPdsF/rUz8SJj/+XIzyXiUzqqJ80WeM96fkgTi
 UI8GYCGKTnEDPKSiXpyx0s8F7PFuCO46PFv+eDCjLASrTstc3+PxvqxEuQagRZnrE4lB
 5eofeXVFmUE3mTYCLivvzXReZYxcdcBM9lDJ0VpHK8QC7R8GPhZDIOG3j/6LqzxzJFzV
 D+1iP7zN1YqXWWGynNq0iqcPm0MOhyRgfjNKTYburheelElAFfgvYn0+E9z0kUmu3g2C
 OYiA==
X-Gm-Message-State: AB4q+uGTSqARGH1vn1D6IAhxt7l188aDuuXqEarGPihlzpsiRaevzWyP
 HfB2LVn146EexJhTDeExkw/7iQTHGKx3wtttATw7jseA++FIXSldDdfUcTsvRYponPUyZw6aIcj
 QTfZp
X-Gm-Gg: AZFdTZe96Ld9j+N21gMC6md8keVmQDKz1E8F2Rcs56yTv+NJjABDL1TEpWh5feDbCtr
 YKo4Fjztq9BxUPewiaCmNAsXJ3dApYEyvt+TiH47N7OtEGL3vFLtrl6JxZg1VhsimrhXWeLDZGZ
 CRbksXP9MCu0tRE7w2o6QsV/awByepw35FE36+9JbziuTQ8O1cx8KGvw44Hw0UfpErtlPuq8aFn
 oRob3FT3RC422Nd9e3vFP2y81zblShzOcSBDHzexTO7Z1nBPkK5mfPQtRWuU9HqtBXCqRh7c8I6
 L0d+1saV4SYI0Q6jEMi7NTu/Nd2JPX56nSjiUu7EedOkVYkhjFoKGObdsmojEqSXmWM7xSfSRpX
 W86Wd7N770n5mwYmH2348Iy5gI+iwfpFvbORkVzZ1omX4tmB8bi/JAPXPrGYyDov+WMGJ9ymI5v
 Dv6BSE//zoU/Jgm8sbEEEE9Sj37RsYiBvTJ8HVJ8FKygxyQTm2uyp1J7AUzW7RSl+EKLz+Zx8fG
 6l/8UmMVDriv119jABoyj/qd795za2dg9BIHe89arOwQ3sRBtoWgRLLUQ0S6XKouA8oJUIQHR7s
 /wUpPQG2zdyKJ5Nu4Yk0yg1iH2FRz7Al0NQkAbrjpVYpGiwU050NzCPF9us4zOGfbRgSWqmfPth
 j1F1mQedg16yhbLCFtrUK9PPT8uawVJM=
X-Received: by 2002:aa7:d49a:0:b0:6c9:26ef:ff1a with SMTP id
 4fb4d7f45d1cf-6c9337ebdffmr1742440a12.3.1797415351923; 
 Wed, 16 Dec 2026 02:02:31 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8fe82325asm915242a12.13.2026.12.16.02.02.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:02:31 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 31/33] usb: dwc3: enable SUSPHY again after xhci is
 registered
Date: Wed, 16 Dec 2026 10:59:57 +0100
Message-ID: <20261216095959.2079218-32-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216095959.2079218-1-anders.roxell@linaro.org>
References: <20261216095959.2079218-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 11:31:20 +0000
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

The resynced core clears SUSPHY when it switches a DRD controller to
host mode. Linux sets it again in dwc3_xhci_plat_start(), but U-Boot
has no such hook and the bit stays off. The old code never cleared it.

Enable SUSPHY in the generic and layerscape host probe after
xhci_register(). That is a bit later than Linux. It is still before
any device is enumerated.

Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 drivers/usb/dwc3/dwc3-generic.c    | 8 ++++++--
 drivers/usb/dwc3/dwc3-layerscape.c | 8 +++++++-
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/dwc3/dwc3-generic.c b/drivers/usb/dwc3/dwc3-generic.c
index 2406f8446179..cd4170bcb817 100644
--- a/drivers/usb/dwc3/dwc3-generic.c
+++ b/drivers/usb/dwc3/dwc3-generic.c
@@ -278,10 +278,14 @@ static int dwc3_generic_host_probe(struct udevice *dev)
 			HC_LENGTH(xhci_readl(&(hccr)->cr_capbase)));
 
 	rc = xhci_register(dev, hccr, hcor);
-	if (rc)
+	if (rc) {
 		regulator_set_enable_if_allowed(priv->vbus_supply, false);
+		return rc;
+	}
 
-	return rc;
+	dwc3_enable_susphy(&priv->gen_priv.dwc3, true);
+
+	return 0;
 }
 
 static int dwc3_generic_host_remove(struct udevice *dev)
diff --git a/drivers/usb/dwc3/dwc3-layerscape.c b/drivers/usb/dwc3/dwc3-layerscape.c
index 108b44c67eb0..afa31c48be6c 100644
--- a/drivers/usb/dwc3/dwc3-layerscape.c
+++ b/drivers/usb/dwc3/dwc3-layerscape.c
@@ -153,7 +153,13 @@ static int dwc3_layerscape_host_probe(struct udevice *dev)
 	hccr = priv->gen_priv.base;
 	hcor = priv->gen_priv.base + HC_LENGTH(xhci_readl(&hccr->cr_capbase));
 
-	return xhci_register(dev, hccr, hcor);
+	rc = xhci_register(dev, hccr, hcor);
+	if (rc)
+		return rc;
+
+	dwc3_enable_susphy(&priv->gen_priv.dwc3, true);
+
+	return 0;
 }
 
 static int dwc3_layerscape_host_remove(struct udevice *dev)
-- 
2.53.0

