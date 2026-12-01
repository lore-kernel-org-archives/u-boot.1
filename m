Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E23606A322
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 16:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FYfjSUmQ;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GLKN+nzX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0AD2E81125;
	Tue,  1 Dec 2026 16:52:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uA4XflkX12IL; Tue,  1 Dec 2026 16:52:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6120981139
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796143944;
	b=mrgiAqa8+YqLQLRdV/GUGJW6XzYkDe73lhAMA8jh1U4Jz2zE7VPspEYZ9TDowwGp2MQw
	 WaiwcS+iRVfVvFjMGCXnpKwoqnikwYr1rFF4MOix0IRoGYc1Hxq/syN72y0MEiJhgzuQZ
	 o5vfvHBwPbaVwW2LXymujBVA00TNN4uIoxR6OYpzXrCK8E6JB9Ej7I+G98AT7Xq8p/D4v
	 HiIMMn5uiYhCUniLKPMHXI/3VhPTDFmecxbqPsolTVNzzfiCNHFptIR4O+V4xk8+XVjYu
	 /Nu4CsTWGIfosG+/2LPcST+Z6d26Nwky9jssf0JvZttR3rRkwoJgK60WYp4k1a78Myw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796143944;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=hJSV5kqBc2YT9wn4Wp1B5Oj38nO+DsWOGTdL3D5IPvc=;
	b=qbf5iD1dGjaAshWqgAxFgUutxoN/gZrgm6sApn5AhMr/G84H+n4QvSjPf5XcmGdRmFma
	 cMvp2x49drYnKyZ1vLv51rgsB2wZ3wbevc/zUp1vUCYJnCeGXtjCcv4AsV9SG5gPH1PRa
	 ePWeqoszMBUMws+bRVFQvlBExwFqcO42D7LSlHTrIICtoz7Wr45FAaVXyjKjHFZLXzoV2
	 7h/PC8lFN9IOp5AUskYuK4uLEBiRRKZ9KhPLGsI3KUo5AeeTf2inhLbyZUtQpc2932WtP
	 icvaHHB04QTESDaS9SWO5N9Ipam5HUx4eCRRG2mxjAoHr1QWx1uKOIoHfOMKXL8FBbw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796143944;
	bh=hJSV5kqBc2YT9wn4Wp1B5Oj38nO+DsWOGTdL3D5IPvc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FYfjSUmQPyPSNpfLtzijdz+98o9Qp8MqfnJ5kwLoxOZ62OZO4c4IfAp6WLBt1RGcB
	 SlrqeU8dCbWifNKtIPSdj79z1PKSMFqxMXLUTI5L3orjXjkAbiQ+R3KB6eFegO0r0v
	 9p5IQmtTKIg+o/c8UPw4Gb7JQey2vqs7YDnKBY44s9NW35Z6BdXfKku8+FKKo+XPNG
	 ySNbBLTKGU6TuKEEGnOFRxANf0gMxkvcwZXW3Q9zh6r8rAabMMBr4UUZBMiUzSjL92
	 uCMh73oDq7RtghwxRDvHWS5mdyU2OBZs5Fhwk8S97ImxSkUpCMU5Rt8ufwc362xakQ
	 KOJ9bncHLxPzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6120981139;
	Tue,  1 Dec 2026 16:52:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id AB8F43D9
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9C0B240587
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wv3AxMOc00ub for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 16:52:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A88FE40599
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=jpanis@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=GLKN+nzX
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A88FE40599
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:18 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4c84abcb7bdso1080789f8f.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 08:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796143936; x=1796748736;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hJSV5kqBc2YT9wn4Wp1B5Oj38nO+DsWOGTdL3D5IPvc=;
 b=GLKN+nzXaTPUbSWwJJ/J8WzwWCbl9/b8Al4RY0qYsDjA79n59WA2I3dqMsFzZ6GiKo
 5VyDy5DOsRTaNbY2OIQQgH2fUgx/sHTNEuEkD3htpuJQl5imVLwvh2ETY+PngfWKRG+b
 oFC0kYSugfACY80x4cysp3vlnFnHhCyqGuf9OEIivb0I0SXPYjpAvOK3kVCpuMJCdXZE
 Nm2rB+Q8bPXpz5NOMmAZ1lZf7xnB7N+Ilawo2Rudv5adfWuLGEUQ/Hp1LI4PoNaGvv0U
 pNxRdVy0k7eT3XksBG+hyrDxJ7fhaGk4ZJcP8CZtX4e+gCvWKKl6fx1mPF38Q8SZSAKe
 gyFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796143936; x=1796748736;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hJSV5kqBc2YT9wn4Wp1B5Oj38nO+DsWOGTdL3D5IPvc=;
 b=vUXL6Pb8FEvk3SwutWck/oK76JYW5/FzhyuZo+vKG2rQvnem3ifPA8WyX+lbyVGlZc
 Xrl4YO+f3pvWOEmQz8tLXr84otCm0tenOhgV6XenwAgLvonU8gjfrAUXazJyfT3rlNWr
 2ZzwQ24Kt6aAB1VrnG9EZ40qQOYwPm0+q/QWvNlz8jpB+fT0S0XTrbN34ajvsXInmTZQ
 GkQ4QSTqhlW8OsFxqdV8aNsjcmBScxSTSBvmJs21CTWjXbQ+DcdhQ3jBKDRaps391GqD
 vVI8OXBp1DAb2F+egEofmjLqihIU2y7DlMYNZDbCxXzNSgBJn4XUS6pWIqXLK9GThq3s
 gJvA==
X-Forwarded-Encrypted: i=1;
 AL+hErG0lmoaJulFa0XgsrvKJ8P/k6vPp2u+EOYSFyuScYOFknvwpMnZsDDWwWKSrl+mRcw7Qv9dQsM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+PlBzm6h8KHnoT2cLhpOweZABNuiQ+lKrQbFr33LhptRCMWmVl
 sBd2gHnMA0AUd+8WI5yGBTWKX00m+PebQGQ6ng8DvyNoenAQm7WwvxgVbBv13sbH8aU=
X-Gm-Gg: AZFdTZd/I4jm6oZ85kjKL9O5Gzsk9QeHM1Erygpc/Nm8ju9mV1oibzJ5TDyCX7RBiDU
 7h+qbY1DtlYN3rt8fkGHyYhSlZr44V0X5nqLN85DwTEIAJsGRyXQY4mXXe8dr4cc60PWwNNaCpz
 6Y0JFOsLPG4z1IzqB4TAKkbnqHGTlB1y9PqUMnoE3tGC9ha+A0V2XB7CGhLJguyU53dQwQAZgya
 PcX5C9kTy8BcZxijTkgr2ErGtMr7I67NxJD5BiTe1pJj0b3RBDj4nH+0r4bnPtUol36wqEYnjtx
 ikKt4yB66nIx7NzxnMqXUJElKppGn9Z3dX5VScVwgoIvbfvj8SjBhX7ZOEW12ZKKf+AuJ4AbUnj
 wfFyVVqzf2FQdmTiMpWStCEajex+tP2IU1wHnhhQTb4u6DtNqeOwFrME6jZixmZ9nCsurYVuokY
 OO7QeHx0Syfn6QToz2VJQJfkd5+rsbZnqUHmiBk7JFTv8jdWnS55MzJ+yxkLIZQgOLnTnAy6Mn4
 xmZ8DJdaeo4FbwRYi6QqJZeQYU9iUEocBdjNuiJnt0koBDNFUwZkZ+96OmoWQZ4iEgKg1cGEpYb
 VU8Kyj2T7bB5SjQRtBZAhxK6mhCprW4Bz63OeiP3OfEr0CiSASYikS0MCg+/TSN6eYvCocU80ix
 x+D90LrGsdAbzda8=
X-Received: by 2002:a05:6000:4704:b0:4a9:760f:183a with SMTP id
 ffacd0b85a97d-4abb400aef0mr75828751f8f.32.1796143936252; 
 Tue, 01 Dec 2026 08:52:16 -0800 (PST)
Received: from [127.0.1.1]
 (2a02-842a-9e22-0101-cd64-f814-bce7-9eba.rev.sfr.net.
 [2a02:842a:9e22:101:cd64:f814:bce7:9eba])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4abbd84e661sm66881165f8f.18.2026.12.01.08.52.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:52:15 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Tue, 01 Dec 2026 17:51:25 +0100
Subject: [PATCH 4/6] board: ti: am57xx: Use aliases to detect USB controllers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-4-c4a23003593e@baylibre.com>
References: <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-0-c4a23003593e@baylibre.com>
In-Reply-To: <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-0-c4a23003593e@baylibre.com>
To: Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>, 
 Jagan Teki <jagan@openedev.com>, u-boot@lists.u-boot-project.org, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 "Julien Panis (TI)" <jpanis@baylibre.com>, Stefan Roese <sr@denx.de>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Adam Ford <aford173@gmail.com>, "Andrew F. Davis" <afd@ti.com>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Chris Packham <judge.packham@gmail.com>, Judith Mendez <jm@ti.com>, 
 Sebin Francis <sebin.francis@ti.com>, 
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>, 
 Patrick Delaunay <patrick.delaunay@foss.st.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143929; l=848;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=mv28clXRMnlDTv8CgEUzMycDUAP7T8C7CzGf/1PGv5o=;
 b=tg7wHvt9um/rV+YrLDHxOVRd+8C7wsCAJXpBgrZiL9BjalvsOFd4iYXFL9t0H/fLKidJgDZc5
 o/5aHRaL4NrBPj83uMUhorH3rulcY4Kyy8pHuYBIbi6cflAvbkkRfXq
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>

The hard coded dwc3 paths don't exist in the upstream devicetrees. Use
the usb aliases instead.

Signed-off-by: Markus Schneider-Pargmann (TI) <msp@baylibre.com>
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 board/ti/am57xx/board.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/board/ti/am57xx/board.c b/board/ti/am57xx/board.c
index 4091601d4f21..fdd145d3da1e 100644
--- a/board/ti/am57xx/board.c
+++ b/board/ti/am57xx/board.c
@@ -802,9 +802,9 @@ int board_late_init(void)
 #endif
 
 #if CONFIG_IS_ENABLED(DM_USB) && CONFIG_IS_ENABLED(OF_CONTROL)
-	if (device_okay("/ocp/omap_dwc3_1@48880000"))
+	if (device_okay("usb0"))
 		enable_usb_clocks(0);
-	if (device_okay("/ocp/omap_dwc3_2@488c0000"))
+	if (device_okay("usb1"))
 		enable_usb_clocks(1);
 #endif
 	return 0;

-- 
2.43.0

