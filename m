Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A27606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EdPVl1hd;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=h1CEVHf7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0914786649;
	Thu,  3 Dec 2026 17:19:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zzrCstAvyXWQ; Thu,  3 Dec 2026 17:19:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6BF2986631
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318360;
	b=rGjoUY5+ZfyZ6GRiyRAuUPd9L2Nu8neExXcqrryOHzCOGmQnqPWzgmvKrYDXpP+ylZLs
	 xAa3+XhItu2DPWSLc8cdkhlPb9fHyq+NORmbTvNGX5DlRiesJB1pFPHxiB7/5W3F80ce5
	 NUkwQA4uOoOJZbW/4GfhLu0Q4eO3R+kNFEKT3RPsjguMI9cGH71VLvugxFOevggJmMNep
	 Zz6+y0lg/v19Bdx6PkdVogx1V9yGt5CcpO4HWheODE++hzk/4NLDyD6MsgnUaxJSBWUsq
	 ex/+YorCLKG4cyzWI7k9FS/QN0DFSWKNp/KPswptq9Ssq9qHANqsFkUIN7AUUbHioLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318360;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+cXeToUhl/LfP+eRotsOYdEVnVl01XxkqlQg9TFAEiM=;
	b=f9YanfwtHNFlIVTN0LzxAEh6vT/QhF/RkAMTzilT7Hap/PruPDvc8a5qcEw+S9nfiRWO
	 d1AYyvFnA6HlK6NsUjz4AtIm1U3uwr5/GE3JmH9/gDik9M3j7PwWv8GhG6yXgvTTHz1UP
	 5MdXnFAMo1hGtEw+RsdEpuRYGzhiXV8oPKc8MLugUO+BPNLm4pzcsoJioD8RKwG6ujEGB
	 HAkppNK3OJTzzU3nsVoibLGKKHodyVEbfD6gE2QESJ6JO+bvKKP54TpiwiJ3vgOE19HDq
	 p6RkvJGEwo8uObFgWwXBoqdshApLyyAl+sDsunQ6UG/Nvt6knhiSLvICQJLrXetxUCg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318360;
	bh=+cXeToUhl/LfP+eRotsOYdEVnVl01XxkqlQg9TFAEiM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EdPVl1hdx7aG1m6ueRdAr7ZpwfBcL4DPki/fybQCKxYabTt2T0KGtgCJkfcx8vPBL
	 EY+F8cyGpxDTuBvbdCmAEkwkofcvM3Btqgjtoj78p3AI6rBOicFX/VScKeIdkOzaC6
	 XrcH7v7sp+wXEHnFN6d8F/3zUnbl9s0QqzQYbBZCVSWh11AuqTDsj9ArJnkhEcDDv4
	 frufZj6x5dX5KfZdzJP5CY5OvqON5+eozh9buUEvH6VbjrhuNHeiC+fRVBzfWiyrVq
	 nPBRjD60oqancR68RafU9SI4Mx9+f11sbLVCPyzkpIAeEULvO4ozJ7c2/EAMvxQtiH
	 um0jJqgdtHimg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6BF2986631;
	Thu,  3 Dec 2026 17:19:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3793A9C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 14A8E40344
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5FpQJwdfiGGN for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0116340060
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=h1CEVHf7
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0116340060
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:10 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4a3517554f7so130258745e9.2
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318348; x=1796923148;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+cXeToUhl/LfP+eRotsOYdEVnVl01XxkqlQg9TFAEiM=;
 b=h1CEVHf79QAwKAJ6yFrg30VhEv+YRe1PcnCFMe/8Uj/tiwXJHcmQtynn0oUluZ3VeK
 3cVhD8v0hCo+QZRY5UWxElD85DH3ENxy6KBBjBSC9QujlSaVRD77fltwUP3EveGhjimT
 6xLq7xraBdVGkLWV25wEpt6reY4bPXtS8o5Qs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318348; x=1796923148;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+cXeToUhl/LfP+eRotsOYdEVnVl01XxkqlQg9TFAEiM=;
 b=kSLzBye88PzGPM8DthjYYgk/J/wPTJ6XQKVIfDegqOghJLF4rPjuJOQJ3S2AMoGw5l
 hJKcGwJ+qD3a0g/fYDGXOZ6cS8jm3rOtK6AmeqePuGzSKjYV+ADC0OlyO4SINAu5xOlv
 3devDIYolSzZgLE7teXLqh2xz0LkBaogYhKzT68GX4OLc9OWqhU7N5J30bcN+0GcY33y
 OdQ1DXl8yzdM9Wk+RUr80etCG/B19df7SduLj7JLYsYFrAvWaSz27FYxYW4ZQunSTO0Z
 2Yr1eqr1TDzMmZBIJmZNgls+ceaKkP/B+aXsjK75w+DpePd1VB9ybDPq/mxrWG7evNq5
 EanA==
X-Forwarded-Encrypted: i=1;
 AL+hErEkgXcAR4LDofrEpXLO1gYB/J67bTQdd5TGXkS8IAQsJmmjWtu9UjAOBc3GGK2Tpmqcm8C1G7E=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+0vWVpWvRk/xoKPEpztS3E0ZUNUgqsLXwjgDWcIuHh/rFAwPWm
 BokGFVwPtUm7VWaQirKaz8OlXv4WHJg22O09uf3UWf+odMLavXbjjmkCZLSgfVi1CRY=
X-Gm-Gg: AZFdTZdEydLHLHp4MSfxw2OKqSA/rCLKviQFBl75cYu56P2n79zn72gcurS6I6wBsk2
 6sr0ZVtCs8AcwkyP2u+tQcJ+O9zh8Mvh0+CENhX96aoQnM1LD+WeJV5Y4hnBF7lIusLrljZySjF
 NZ4ahpK77dWWB+hQT22jIEn/LPKF+zOekHl1TajXEHTMcdNg8Xu/dGdQhU362F4O+y2R4Fuxca0
 td+quhahzCPy8bgoNHarJk+3ORVML6ccsDiaWMyZeOXst+frjmpQpbDzNJirRG2+HQADFZI9okg
 RB0RTPkMD4N3fvpk3Y6ch6qQMg8qcKQFk8hnWL110IlzUU/iFaBJuYepTfrBt+JW/fp2dNlxliv
 5hmjjlngWy7f8GW3kdv7H3E0MYyBYlnDrbbkoolbHuyhjtQ+6u60QdbYCVWfunu9ZJdDd1QfaqE
 9gggv+Nxzuxyp+Z9av+eKtOgrPFEgjDOD0OIrjtF90yEdiH16Mn36wT5C/V5Mbyy9PtC1n0Lp91
 d+2HiS4BcEW8EwW0F7XpbaqNo2aP84lw4efiiZCS2DXD5hD4Dax1iqfM/eRxjIGPfHBb/aR0+fP
 PHZmL2ptUX3b2kpD9C5pJplt27YtHvnbvwZHfg+n9WvzJcu5F6c4gsf55fq7pYNqHQR8pxAlX8z
 9gdDZG3lwRHkTpURTSySQ2v1ZRFeUJviSjCNq7npeF7f+LQ0itd2VP7EXKDzaMH9eGEFJJj90HJ
 a+1E1M7jBMEX5xU1pQrO1azCl3Lw==
X-Received: by 2002:a05:600c:848a:b0:4bb:6626:5a25 with SMTP id
 5b1f17b1804b1-4bb88813462mr734796285e9.20.1796318348534; 
 Thu, 03 Dec 2026 09:19:08 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:08 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Sumit Garg <sumit.garg@kernel.org>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 05/29] arm64: dts: st: add CAN1 support on stm32mp25
Date: Thu,  3 Dec 2026 18:17:50 +0100
Message-ID: <20261203171852.62649-6-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
References: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The controller is compliant with ISO 11898-1: 2015 (CAN protocol
specification version 2.0 part A, B) and CAN FD protocol specification
version 1.0.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Link: https://lore.kernel.org/r/20260820091652.43541-6-dario.binacchi@amarulasolutions.com
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>

[ upstream commit: 7e62731fba26a58f975815add1e3146eaaaaa9c2 ]

(cherry picked from commit 3de3ce4cd1862224d78cc8da29550dab9feeb43f)
---

(no changes since v1)

 dts/upstream/src/arm64/st/stm32mp253.dtsi | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/dts/upstream/src/arm64/st/stm32mp253.dtsi b/dts/upstream/src/arm64/st/stm32mp253.dtsi
index eeceb086252b..7e82f01fdc10 100644
--- a/dts/upstream/src/arm64/st/stm32mp253.dtsi
+++ b/dts/upstream/src/arm64/st/stm32mp253.dtsi
@@ -43,6 +43,22 @@
 };
 
 &rifsc {
+	m_can1: can@402d0000 {
+		compatible = "bosch,m_can";
+		reg = <0x402d0000 0x400>, <0x40310000 0xd50>;
+		reg-names = "m_can", "message_ram";
+		interrupts = <GIC_SPI 91 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 94 IRQ_TYPE_LEVEL_HIGH>;
+		interrupt-names = "int0", "int1";
+		clocks = <&rcc CK_BUS_FDCAN>, <&rcc CK_KER_FDCAN>;
+		clock-names = "hclk", "cclk";
+		resets = <&rcc FDCAN_R>;
+		bosch,mram-cfg = <0x0 0 0 32 0 0 2 2>;
+		access-controllers = <&rifsc 56>;
+		power-domains = <&CLUSTER_PD>;
+		status = "disabled";
+	};
+
 	ethernet2: ethernet@482d0000 {
 		compatible = "st,stm32mp25-dwmac", "snps,dwmac-5.20";
 		reg = <0x482d0000 0x4000>;
-- 
2.43.0

