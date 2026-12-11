Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 739C7606A325
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 10:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fXiE3Sh/;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nuZUzZhG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 50C1280DBD;
	Fri, 11 Dec 2026 10:11:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wtfvwemckWWM; Fri, 11 Dec 2026 10:11:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9F51D81004
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796983901;
	b=MGyFeut3OYCtWZCnaIm06hNoE0ZrRI7uhq0BRPpK4TsB+k7Z0bAQN+0+q2st3454mV/X
	 jIA6UTfE1oXgxL5J17iDHwbxrICsdbF757scZo8cxGa2StQvJapWfnQ+qNMdGsD2vUocm
	 bs5e1VlMeLjr0DINv2aRmcAwp/IrXeDt0zyJTP9pam0nXulVx/07b4BvFWKelbPalhOMJ
	 chXLmQix1keawPsLlDm8p4EEfVqeYPJuwFQtCe1LYh4Yh2C53+twuCdSw6HMHgHuQilpJ
	 Z6jl4Rx9wXhe28bdLp8YGL7q5x1MsFaQpJDWMw3lrBuYPsYSANSLHEyEjiEkwftiPHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796983901;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=bMHrbsWB7L/93ZmlAIBnIgFWkaNLxFnmRjkC0oCMRJY=;
	b=D0rbzW347EuVpK5dLdsL9wg9sW7244sqsvvEiu6HdTF2mDFiVeYj/EcMHmTX36gARb7q
	 FQbTMDNzoYBPb9TQhjdZNysH8Qo4yMB0EgBRsIYorj7XXPl0nbXALHz3e82qqfXGEL80r
	 7GoL8o03pU13ziUuIr3UW+lUOR+KjJYcI8yHDVFrY7q2aR5RL6hgL8Kl5tMZF7dH7uflc
	 N6QnACamEowAriJ7p5igK8975F6HU1JUJAC8pguHj0R/TbidfAkxUbxuGdVWm0h+0P8yl
	 XzZcIFzTc7HKmuYIzNms2mv4LaqfcdEI/sBYolss1kUzzYdjz7lk1ASDdh9QlJBaUmQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nuZUzZhG;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796983901;
	bh=bMHrbsWB7L/93ZmlAIBnIgFWkaNLxFnmRjkC0oCMRJY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fXiE3Sh/qGo2OU1PcYVHHy3egzGKchq6yEE4hXTn/1pPK1xxP0PaDvepB2WdbIJTa
	 SVC9HMySiguoJS1ETOOwmoDMYqkINXO36uu4/phm6ACKbDiQbQEoPtWDLEz9/gVPb/
	 gS6JvZ24r38x1jW4sX2VgkInFEwsFd2tiLaLYIBCkUGujy/vyoa7YVRgTYTUuF5zTF
	 eU5cJRaxIc54P4Mu8jZxL6+JbvYTcIGFq1+jRmMNDIFF0f5ckPXkJlH9nSUkz84baa
	 7/MwJfqCEqiwYb/mNhmUAC3cXKL41Zgk9jmdavK5vI5fWqY44BNB2EnOPbTfVeNf8E
	 sy2U8LUM3IklQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9F51D81004;
	Fri, 11 Dec 2026 10:11:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 42193372
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:11:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 34456805CF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:11:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BB7KM1nHsBIQ for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 10:11:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4903080854
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=nuZUzZhG
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4903080854
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:11:33 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso4295405e9.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796983892; x=1797588692;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bMHrbsWB7L/93ZmlAIBnIgFWkaNLxFnmRjkC0oCMRJY=;
 b=nuZUzZhGgemcrhFPc0pMuiNk7Wef9+L11tUxE1FzuzjyFNVYZmfcyoAcrJQDi+/IJY
 Ogd5MtYdp6uHWJL183B5HAK/d45SZ7lWso5UtPHGi+yHEHV4B1/wBLGz48KmnG0QORQf
 1lzmxM13L6y45027LlxYYsRZ8MndRIxSgTxfw7IsqNSI5qaZgYnvI99itD3mRTT13XVb
 gH4hzpkWPQ4pLPbrfnswWKHH1s+CK9HRBHW/zYuvvIBX4Q6tS02YD7EcGAnbtBEl/a3+
 c5p14vyVdd6roYnCNBVfmnYUwu9mOC9K1JFDRY2Ua90XscH0YYdFjpfroqGMdnE4Fx2R
 4nLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796983892; x=1797588692;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bMHrbsWB7L/93ZmlAIBnIgFWkaNLxFnmRjkC0oCMRJY=;
 b=T+GpeWTpholtlwMGkWQTEHceGqbsqRiA2S+TN/Syn+PF7bYMsk44izjoXt+wZeMYle
 rrAL5uk/rd/vYP1buLM/2s0oIZUY0kx1BttfYqITyGQe5g8Dz/ZT70xhUf7GWiJaEbdv
 sZBAPqNXVfkBsurHIDXQ3HeFK/+AXUcZQLLb+FZ1rFZtdpSwUtMwNWN3evi2iQy3sd4z
 VVs2QKyw4UBV6ui1fJ3vXVFe4TUgpzgm1EeBx5kxhmTM4TA648lstd+KhZDligExqTsk
 r2jra9l1M7dl/xKzjCVM0/KvdBJxgGnxtzSg+sCjNuk1+UaOUd8bXCib7cfNCg/rbeXj
 XADQ==
X-Gm-Message-State: APuU4Z8BW6FDVVtIodf1Cw2Xpis3RSlBvKEPH1r0oDj40VXa4uXRQDLj
 fznhrgdvyPMvqYnwkrIHmX7kRP/sOmqDn/R7B3JzAEVW3Ck7vmF2G+4vtQnDAdpoHiQ=
X-Gm-Gg: AZFdTZeUMRqIHRz1GiBC5X2PNpzPnVgNvM8+hQnZevTS7B905UXhQpiapjSW0cD/0Uv
 HTQDfZolxgXY/XOW4y5laatFLXyWRNvOzJhFs54D+pu+gpOESprHfD0D7MZfhpa1fVmd8MB4QHq
 D/ANTvT/fsvGb1rQZ9dfHEj8OYpgpZ+urX24PsmJsi9Q6CKpxkThO1qq5i70aSWPhmqKmwTe0Tp
 tdSxGh+orgq/ZrIsnbOk86UwuMSycImzjQx+iSyxx+unmiul+Sa+4UAJWYnOFMDhuynDYQVUHgw
 GP2PRJCXBlvdM4c8iq7quHCn6gmBN/n9k9P7Ws+QdaCzptZuVCEW/EyxZ+kqkDufTqNszkk9GLn
 i2bjXrRj/i3L8XKUX4kv6Z0fTS60T608PpAC4WmUjkrZstq4NSKGLeu40qSMVrsCQQ1U5xbM6OL
 3xQz2+d2yRT1nzyOYG+yV1y84cai7o3IleEob25xnhMJEV3F+kfj/iytM2tlfP4SbXGiaK3nQJN
 CYkEWkbQ65xmfxsF8x9upvXSSB8ljPtEk5dutsZgZgL2gwwD+JcUJSlCqEyihN+fpyluCIcnLDa
 OfaakXkLnxAxn24aWGAhtVRMHKwflAgWYy5khe5a55TGrVnoWJeWUtD80dmyE2aAEx0S6R+czno
 A3cVU1NU/iMDLL0u6Vyj015zEMfPeRkIeXkDBag1+x+T/DqfuSsImMhbuoUmNzhD9wvF6ldIuLl
 9aFQrQunDS/A==
X-Received: by 2002:a05:600c:818f:b0:4a0:20b4:ba93 with SMTP id
 5b1f17b1804b1-4bc2c958f25mr18257185e9.16.1796983892145; 
 Fri, 11 Dec 2026 02:11:32 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3f7dc4089sm1268727f8f.42.2026.12.11.02.11.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:11:31 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Fri, 11 Dec 2026 11:11:30 +0100
Subject: [PATCH v3 3/6] ufs: unipro: add HS gear sync length PHY adapter
 attributes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-k3-pico-itx-add-ufs-support-v3-3-5623243c47e6@baylibre.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the PA_TXHSG1SYNCLENGTH, PA_TXHSG2SYNCLENGTH and
PA_TXHSG3SYNCLENGTH attributes, as defined in the Linux unipro.h, for
use by host controller drivers.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Tested-by: Guillaume La Roque <glaroque@baylibre.com>
Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 drivers/ufs/unipro.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/ufs/unipro.h b/drivers/ufs/unipro.h
index bde1490397c..6e6db972a10 100644
--- a/drivers/ufs/unipro.h
+++ b/drivers/ufs/unipro.h
@@ -106,6 +106,9 @@
 #define PA_TXLINKSTARTUPHS	0x1544
 #define PA_AVAILRXDATALANES	0x1540
 #define PA_MINRXTRAILINGCLOCKS	0x1543
+#define PA_TXHSG1SYNCLENGTH	0x1552
+#define PA_TXHSG2SYNCLENGTH	0x1554
+#define PA_TXHSG3SYNCLENGTH	0x1556
 #define PA_LOCAL_TX_LCC_ENABLE	0x155E
 #define PA_ACTIVETXDATALANES	0x1560
 #define PA_CONNECTEDTXDATALANES	0x1561

-- 
2.56.1

