Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD5D606A326
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zo37YazM;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=df29PEHJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 489778103B;
	Mon,  7 Dec 2026 16:18:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oKngvmg-sCsG; Mon,  7 Dec 2026 16:18:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EC9DF810D6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796660320;
	b=Uh0T+9Yl1Z3kRrH1QwCTMElgxV2H7TkJcpzf5jSPL0HVyzYgIy9k4CceAqojW1dKKbZQ
	 uaO+jEbhWfq9VI1zZTZWukSxLIWxP90BhG5cfp7JN+O8GEu809iCxIEAxElXchqwZfOqT
	 ymILIMvAnMoGPkpKq7Jc6aZQcYbSzriklxAzDWZZnRDJp0pqzKC+UjobqQAehsAGVfKeK
	 QijJHHKzw2S6zI68M2LjaKrv8SIACso9PH1f5F93sXjgrdKh8s6uNAvKFtB+ntOgQpT0W
	 wFe7FDm3v2LhH1fjncJM/7AMiFT+lsUr5Ra3jsQ24Rreig7WU/aKSgGLdnm4EApcM/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796660320;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=PqoPZ28aKCVxTRRAQNdpmZJafQJqEmxjzdRtYHf/2wQ=;
	b=ru4arIcZo3oqrgSXZJwI1YoScsPuRAE9VhQGfGYO4TIfzMCvrBPbdor395+2AmKODAWF
	 TL2LcPmFBfO1gUVuQWFOLeWvMebrObhYFWclPuVC8cMigI+vj1kwOABfF0XLEslaiVuu3
	 wmlEf9IGoHp46eD7GPPSxpM5skerLpH33SIRqo9l3IMz/DbUsuZf/lTtmNUGQi5YUoil/
	 qIF4IhZNTifH0B2MEu+jR4D3T+/UQd70gYDX3ECG2Qy7JrEOVG2pgtbVm7W0+MgnIjLmr
	 vrrDlGKdbBCV6M4ZYPBCFMJ13sje8II2CTi3ROaO0eAvkg1dU15P46FWOV3bgMtLF/Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796660320;
	bh=PqoPZ28aKCVxTRRAQNdpmZJafQJqEmxjzdRtYHf/2wQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zo37YazMDyNGAsqwGuhgoZfiBi/Kz8fj9zuKUm2VEmm7UciJ4fok9vIH2NLboHH/z
	 KIDWMFtBE0cvw/pYNHxvJF+os7K9tEbcx/QLeLGpW5fPzhI2+bzAgCwCfvAcxtsL70
	 fM1hPa9RNRWTjyWS+57mmrkJpPxtDu4KQKQiWPhjJj/vq2AXgVOUpAin7WmmnOy7Ec
	 Tk58BCuqymZRI/eOlj1CViRzg87GID/92AfZbUQVpEYb/2Sm2N4Le3dw/+fCG+dilk
	 1Ye2qVs30ny1KuihyV5NHFy2bGD7GumdxK0kJQPuJ104NSJGi5grbgk4P4r3RnOc3o
	 8ZOoYHXIv8B7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EC9DF810D6;
	Mon,  7 Dec 2026 16:18:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6CE06B6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:18:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5B5AE606E0
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:18:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nvdbq0WVnZGT for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:18:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BCE76606D7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=df29PEHJ
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BCE76606D7
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:18:32 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4a35ac4475dso22899725e9.2
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:18:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796660310; x=1797265110;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PqoPZ28aKCVxTRRAQNdpmZJafQJqEmxjzdRtYHf/2wQ=;
 b=df29PEHJ90FQr3WKHwl3gQbDuTSC47gnreQFCjtWpvfGDaq43HeFk2bBroXuB6sPve
 MTl2ZW8/23Ph6ZBjgFbdJEKspd6ZjN/+hYGCKQfxENWdC2Ktjgs8c7yCCvfzmcmXyKdC
 IwKAtWP07eae6OF+9OCZm9FealK/emwA6N4yTNIs23CNcvnMlY+JlJn7YhaF0xq1Wnm+
 psqpbOHqv+F5Q73Dx1LJdHshKZiKlJgRcPj/JzqgN16dqIYG48KdqfaqqqZr/0YKzlsJ
 cSHiQlq/pr6y1CKq9TE/vjpJowlT5XYfLZGOU1Dz8fsti7DQoBVZYdB2+uavXAS0CzIK
 LGQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796660310; x=1797265110;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PqoPZ28aKCVxTRRAQNdpmZJafQJqEmxjzdRtYHf/2wQ=;
 b=VKn5xVCPdrsjaw0ga+lx3zZj+QApacbwm1ozrZj/XYCIUdnt5up6xoWAoAYxLlgqkr
 z7w8Wk6n78FOJfzDgZ9qLL4DBNRUJq/0zov4CQShAnS6qxS5cxbWmickuyn4jjzaqyUF
 Phfy/8DVeFPEnMuBpBMcZLU/Yni842hSWtMIn+ghAz2gOQH7MOkmw7szDQupcq+13lCA
 8YVK3tVGeRWHpjhx5fENaei3Eer9EyvDgOWwijN86SZvYyOkLBbCuSFFQ4ZKS29ddENc
 XOON6JY0oigqWabnNaHamPGaPwQRJxz4Vuq7CxMmkMrWRzuZvt+hwEYT6nSvZql3eTCS
 ByhQ==
X-Gm-Message-State: APuU4Z9HUMkSlVXm5HCziUVz/cJUzphmEQV8TBGWpMXxIVq50Z6IrD8L
 QzSZl+hJGdGz1YzTRXDFI0ei1KPvXW6Gkx146ydIC8PVVB912eQ2cUi0Rjl3a/RQbOI=
X-Gm-Gg: AZFdTZfFx0B18LOz+NSqV6EiIWfxKEv1ZHiwCM5sUjoJhl2ak6+a6eAYxcycggsVaNp
 VFwrr5Xi1sxx1hyz6jX9XuLenkrbc939nBU+Q/UMhUZWlQ1MHx91MQXRiE7u+F0co4/EJSgRuCp
 9eLVWx/cuoPWtgWNcHJEfqrQZZ4XCLVG8YHgpT5io+odhz23WBPlSW9Gcz0OPw5dZWnpJ2ZYBsX
 M2Soof4ZM1k+TzdJboSZMcDXXTeoOSVRS8VZoYJJHdaZejGzo0lyg2E/3cwOBZiyD/cakmBedGf
 r8g7Fk3UVg4uSTaKBcdrx2Xv8wlkGHNvamYIWCudcmscUrXogUag1pUHR9mNHtQjSLXIiMGd6Ek
 MgERJOk1klMtUTwlI8ruB/LSQFH+xlJLo6FROFp3+iNOwF9UeXPERkUohE8pRloW1sHTdw5rCBI
 Y9WKStn1v1Qqi8gUwoLeYwiLlrkuxRM8at+OWTIQE16Ctp0giawWXLaXn3FA74UtMVTld72BLa5
 g4DTtg3e/84HH9x0fw1A7YUNG5XVJqiIRZSzV21H6RUfnhsGNROudXGOAMZXt3Lpgro/idiYASe
 bVDR+OJHuuBefCNWK/oHU7ViC0URbwBT7dFPu57s3Xfx0rUY5F//IOtuZ2Ii/S2VYZEMKxovc0r
 lsLz8ABo3nn9g/L6jwAtGYEA=
X-Received: by 2002:a05:600c:4e56:b0:4bb:fb13:9ba7 with SMTP id
 5b1f17b1804b1-4bbfb139c57mr87421505e9.7.1796660310517; 
 Mon, 07 Dec 2026 08:18:30 -0800 (PST)
Received: from [192.168.1.103] ([2a01:e0a:a2f:12b0:658c:929e:76f5:3d64])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe06edeb7sm688344255e9.11.2026.12.07.08.18.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:18:30 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Mon, 07 Dec 2026 17:18:57 +0100
Subject: [PATCH 3/6] ufs: unipro: add HS gear sync length PHY adapter
 attributes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-k3-pico-itx-add-ufs-support-v1-3-d806b6d2db00@baylibre.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the PA_TXHSG1SYNCLENGTH, PA_TXHSG2SYNCLENGTH and
PA_TXHSG3SYNCLENGTH attributes, as defined in the Linux unipro.h, for
use by host controller drivers.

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
2.56.0

