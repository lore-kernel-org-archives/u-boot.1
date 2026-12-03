Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E689B606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=z/I6HUr2;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=MC67LKfV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9C3BA86060;
	Thu,  3 Dec 2026 17:19:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eYF6D3GB6Cas; Thu,  3 Dec 2026 17:19:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E0611860EC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318348;
	b=IyN7IpjzAfFQp70KidPa9v1QjIyz0S/XM7WVGLl+/DI5vf1GTKyspjEEVGe62Uou700w
	 j+nFdo0vfeBlhXNnKjIkYT3MRIkPj2p2vbXXtncmvXl8CL1kgRL1vK2vl9mvSoZ/8X6Zu
	 LuAfW/wMI8XWvAqmBkWF2TPTpFp+aIV+RbG75VssPSEGTMgTFxGYX5BQ9qnnZSTjKa0ib
	 hOh1WcyFm02WDgz5atI1g2+Hic2sZ3a83M4a1hBUr4ELWMb7m9uL4k1cHrxD5kcmL1XOS
	 JkKATj1Jj6l1yZsKo7X/WWMRss4odGl1G3k6yixu+aDcmOIVb+q0aHnOXFSY2OErr+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318348;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Mkgq84RQfrxqxBlyOtivgcDiM67AKCDupGSzzOuAKyE=;
	b=EZrGf6RUZVzTlp53QGvOfs+BpiNpJwOISitsn91xglr5tbz1/mVLw4oFvenw8Q2VCRHw
	 ol4wlee2hghbObJBrUupRGekuClFcL5vBdyMF88Gjpxi48zuFoXiL61YqVuQNGeOj4yx+
	 KMLsVeoXplG3NRiirSB2ZIQBjn5MBGuBCIuFfxB8fxS76u55AqPJauKWsL2CXhqWLYJev
	 YZmIuN06Bmqt9a8FZ7ZL817O1j1s6Eh7w1VP3Gk13bux1HuJGCRKH7mVUmbu0ked1a7GG
	 RT7/2MurkWE0MU4NbMCZdp9IicdOY9H06XEhq0JkqWrbAbXlBqdsGJzbCgsbghP/bSA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318348;
	bh=Mkgq84RQfrxqxBlyOtivgcDiM67AKCDupGSzzOuAKyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=z/I6HUr2mwz5SCIWc7/sJBSbH7jTX786ijjIFcqoDe2YFgmeTCriJmRvLpnP9eSco
	 HgjJ9prCh4Gqmlzcud4rBm1cM0giuV5Lq2bh52eMv4errGYIq65YGsKHLFIpd9WHfG
	 pT+fO0ULovdcjcRnK+M3rvcFq0dDccnca2xaWRz6ppeNBdDZR5xYlPBChR4/jmzZv/
	 kLlijvWG+x5XSmXwLw6qXDKkaVIGcdyDp/vodahuHhusZJwwalgLyUMQHwdOB95hwd
	 +MjG+es0iusfxtDZDu9Nxcl8bosr3OB95inpWh+jmncT2zgbrcE5o0XIMyJWuZXPfK
	 AeKVQ1zwXCOAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E0611860EC;
	Thu,  3 Dec 2026 17:19:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 818C02C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 67F1540AE6
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CbRgu_iGjzZb for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5F8E040B13
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=MC67LKfV
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5F8E040B13
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:03 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so62072f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318342; x=1796923142;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Mkgq84RQfrxqxBlyOtivgcDiM67AKCDupGSzzOuAKyE=;
 b=MC67LKfVoZxkOQKneMbFaOMW042rUfxs1/n1z3rKRMZG+kviHGFIwbbBZzFTy+phIo
 dLn0m5ki2co0NT8wn1P5rpEpH3HacmnC+8HclJ3P9ewwW8liMRpFiB7CnyZ14yW/OjD0
 W6VsmDlrkkUsJLgGyNjKG5rxZvfwa7phpBKKk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318342; x=1796923142;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Mkgq84RQfrxqxBlyOtivgcDiM67AKCDupGSzzOuAKyE=;
 b=xvL3uTC3UCNdepl/FImjeB1+bXVcAJPl0bXpBiuLjSGwyz2fSYQpS0XKXWm7xzXbTt
 Af4PlgLROqFYwNXTicnzo7SnqTEbBpr8Avu2WaiHPqBCQ9uxIY3ptIgYyuKQvHeiQP/j
 Nh+yCIxhCS0pgPvFX/Nj4eMa31H8QKg/9XLNurLJ1ws6+wWbwm60ba22hy8WbdrqYlOZ
 O3qkqxsSc7n6LWw10gaH3RYRX2EbigP5HtZ9/Jb0mebwFdK4i03Nax/bnvuWFJcW0zkN
 F6d1gY4104h3reiSOScU67lKMT3SQWg7vNKSjNzrSHF8TKmLMJquV2YuFX2X+8pTJ4e/
 OVyw==
X-Forwarded-Encrypted: i=1;
 AL+hErFPCd3qgP+Kx+HP8tsucIlmFwTd1xdIlcTL8TAF1kQWnzF5UPhsUxbklUBYKpGA4fj5jm+6jz8=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+usJoao/TkGp9jjMTRKcTwu4ms+3Je4gbeZZTiMnPQUR/+PuYN
 /AogsGtvOs+WoPaFRnJdJa8OqCE3PCgrDIxHTuoTCA9G9rU9wXI6mwAVQpm7wCiozyA=
X-Gm-Gg: AZFdTZeLNZW4hNFHtLttEokzSg5sqEVtZ4xaPnv9ZddRxEZh9T51WRLJPNnpjCXdo9S
 /c0Nk5Rer571cSVYcFQCK2sbyfyy70FBsx/kW+m0+HVhSlZh6iTGjaBOjyAamRICfZ/wYS0WVWv
 PRbrkgegQxSBmI+ZdQrW2xmHrA71iY1EifK9N7ezd1XtZOaAGRgHCz0Em+Wv9IqW7yKzETumTH9
 41cci0K7rJYh3hgkNLVo1KCxjzfrrLDRpeoWP8t9t+grm3J7uro7JuLuKzEhi4rnDjyApL6bm3r
 crgyroOPP+Mkv925lEwyRg2SHO/rr4Ar4DMSLm24IeQrDeZnGpSza0QlFhFNIF3HEW7usS//PrW
 fds8fWFFq0kOotUyltWfwSGohhIS7OqU9sssHkQzEVzpbI7vFo/BYm83NQipUHGQ5ItxJvMiXT6
 nSEqdeahgb87U7efCwcL2jhUhM/rPyQchD+9c5Uq/cW+GsHk/DAkfdd0ZyizHpY9UFE/PmhYrvb
 xJCNDnDEskVkWBfuOZQjwso00r1Sa6OFZlR8fjzbWBEpoZ0jYzS5zp8BOuH59QYpZb+xQdwbiyQ
 XDuYU6QNuzu1mbvqafc1DRboca5q/POuiCCpq+5dZf/wOSj4TuKdfkncNfjTyel+wImyD0Aej1C
 3iUnE2K84Do3Wvic5gsmyUPbq18tFRTzSSXK3uE5aubGq068exHC1+3i0ZG2RahoVnoTGRiQYqz
 ASRUTjz6GLliXF4C06lSMROJpTvA==
X-Received: by 2002:a05:6000:3102:b0:4a8:9836:90c3 with SMTP id
 ffacd0b85a97d-4abaf7401f2mr84328720f8f.16.1796318342222; 
 Thu, 03 Dec 2026 09:19:02 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:01 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Sumit Garg <sumit.garg@kernel.org>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v4 01/29] dt-bindings: arm: stm32: support Engicam
 MicroGEA-STM32MP257D-RMM board
Date: Thu,  3 Dec 2026 18:17:46 +0100
Message-ID: <20261203171852.62649-2-dario.binacchi@amarulasolutions.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add devicetree bindings for Engicam MicroGEA-STM32MP257D-RMM board based
on the Engicam MicroGEA-STM32MP257 SoM (System-on-Module).

The use of an enum for a single element is justified by the future
addition of other boards based on the same SoM.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>

[ upstream commit: c673bc61ca926f664905c63f1455c7f95858a437 ]

(cherry picked from commit 6655c9d906a8aea1727ddf748c0e8ea05216d56e)
---

(no changes since v1)

 dts/upstream/Bindings/arm/stm32/stm32.yaml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/dts/upstream/Bindings/arm/stm32/stm32.yaml b/dts/upstream/Bindings/arm/stm32/stm32.yaml
index c6af3a46364f..58a639f098b6 100644
--- a/dts/upstream/Bindings/arm/stm32/stm32.yaml
+++ b/dts/upstream/Bindings/arm/stm32/stm32.yaml
@@ -196,6 +196,13 @@ properties:
           - const: ultratronik,stm32mp157c-ultra-fly-sbc
           - const: st,stm32mp157
 
+      - description: Engicam MicroGEA STM32MP257 SoM based Boards
+        items:
+          - enum:
+              - engicam,microgea-stm32mp257d-rmm
+          - const: engicam,microgea-stm32mp257
+          - const: st,stm32mp257
+
       - description: ST STM32MP257 based Boards
         items:
           - enum:
-- 
2.43.0

