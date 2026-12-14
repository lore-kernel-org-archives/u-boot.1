Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4746C606A32F
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EcZ4aahx;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OQ338rpd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1385D80F3D;
	Mon, 14 Dec 2026 16:04:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RBiidcJu7R-N; Mon, 14 Dec 2026 16:04:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E5F2F80E96
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797264255;
	b=g2R8m4H57D9SxU8p00i+z9qffNAbHasP5T55mJU9AYIjjar5Mj5vZbV6iYdAcUg1MQUS
	 7h98NLsElpcM2DHhz7yeL6gE6lP8CPK/3/yDiKNNA86kRmxLsr5wtHYvMIW29wUJ8xEBF
	 93gYac7UZQ6cmaXlA8mCJAOWv7Kodl83DPzEkrz28nzcDoebGxAA2vacXl6twT9pMg5hV
	 i3edJOmzf8xNcTJh2SrSF2CvDPII/r30F1RF+HxW4j5JrFnIafiZo+K78Wka1yqGCEJsb
	 yoCllxGOcD1yEXo0gbmzAfWz2XTFce0PF26JsT2lhJ1NPI7SpBgIW39bWU+negDQcYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797264255;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=TdsukrF8jlnR9JI4TJ5+xy6iOo0q6urrOASVQ38M6yI=;
	b=WNlqzPA79VR7IxfM/HC/q3njmIdnIAaQ+rkjWEN+wdQo48yz9IQpm6kpc6t/hAaLNBUl
	 YzF8kbAk63JyPwlaHOJoeOFz3jGcbkTBtbV5X0L8C3PjtpfRSpksLVFxpymLZ5RX0bx5o
	 FYh5jQzSV5SEm4gZRQRE5QnT5qDTJYGIBlRb5D/X8sjmEjG7++bqmjBlDLPZzWM5qFPjl
	 1oqPYVbTre5ApqpMk1tf5IHRpPmlfjQ5HNUmCI2oWNXteuW4dCK2P17XDcPONAv3prBKI
	 5s3yCuuliCHPgc2maE1qfgzu1tL+ia8ruFwzLWbxS6t/X2iwKPOI/YwolFVjhyYxXOw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797264255;
	bh=TdsukrF8jlnR9JI4TJ5+xy6iOo0q6urrOASVQ38M6yI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EcZ4aahxmJfk7vZQsKpMx2fHiJwtfTgGFz1lBhyL8Lrn63ip/bL4YSNoGFATy9Gdh
	 6SjWYcAvsiEFjGRBled6Vicwmq+erdcVNMT1nHnz0LbE7NGiXr9L6rrVCvqwDZHZBz
	 APMengy5gYSeYbUbDvZQOpBXQnCeu1vkAhkyojuUgKg0f8GdDPcDPJyk/AiHQ379mZ
	 t9jqbY0QXMSGXVIihvt3Gu1kA/Pqt/v5dWUJugacDkUcwXaDLScWvMaNqrA+YNPC04
	 lr0nyXL5BIbxt1/q33dy1Z6YrYJl01jLUK/T5Gvd3464fJJHk28EP5Iw6EK63XViFQ
	 +O4JC5cQndW3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E5F2F80E96;
	Mon, 14 Dec 2026 16:04:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 96FE392E
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7D404400AF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pWYzUU_QjMX2 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:04:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9C07F4008C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=OQ338rpd
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9C07F4008C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:06 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bc28257948so34514615e9.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 08:04:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797264244; x=1797869044;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TdsukrF8jlnR9JI4TJ5+xy6iOo0q6urrOASVQ38M6yI=;
 b=OQ338rpdmyKvO5DhuPyMtS8QKopukyPc/NvzqbEjxT/LCZqkBj3VunZTIBt7ePo5Jn
 R5eUXT9AQHKw5mI/zcGJcn54FGYxU2lA4nXTOOnOLw8oy5P33cUtFo+MVDnh0DdkZX9X
 7Px0slDhMQa0zZaFqj1K/6R0q0qKfFHMC8paA2tLLeM7ueGU9xk7QLQEVTMnv0waxKJq
 Lm8MEvSgnqkTOU0CHAgHpJdcl6z0jQKuZCHCLAaKSdFOj3OF5F70gDghjLAnKKb5hznR
 cVf6ZKR1SlueYJP64/ShfBWxXA40r1Dlfek3C3MSNxeXio9i22r4X0txzQNCqaXa12eE
 dA1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797264244; x=1797869044;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TdsukrF8jlnR9JI4TJ5+xy6iOo0q6urrOASVQ38M6yI=;
 b=HWIsc0NzTsaBIgxJ84WtWbzkc6WxlFbWpy1bSX5JLFQCp8vP1mOY+HbeK2AXOxK6FO
 DsGiGe9lGjaktzW9jWbTuUdIVuHgc0I2txrx+Qxm0488HyWnBSxbI4AI3lhDCY2tnm6x
 Ndy33XNkIzK9xvRwBImV3z2wg+XLUV+jhsA8T+bai/1btEy8V9cpobQ84vqLkTi7V+Mi
 +bEragsm0h4dQ40ezIgOaP/7nnIODaTaSJSo5pbGVjbB49mItXB4JD0ut6R6+LHp/8zC
 qKlRYu59RTDfleTF3k4q8HrS6orp1mbwELwHOFq5q3gDJ1MdCQQNSNgEe79jlHfCO8Dg
 0Gtg==
X-Gm-Message-State: APuU4Z+3KjgmwRTzmGII+Mz9s+7zbmwbLTaoByi9Tqh+ju5wOeQKLP4I
 odvd6oo+yCMaWKuRrzd0QdhA6fzGVe+aMpwZTy/3M9CUlyhJ8RYyPRge4gaVTnQk6kYUvsZ4upE
 3XSDm5rA=
X-Gm-Gg: AZFdTZdCxn5TwxXNDMNIv6KuTC5/Gzng5t+BrGdqbp8ZKiW5ZFpBMF9XgqQmBxD/vWL
 Wj1I98jpTqtJhI8xP0UwjityRCnSBEgVjwNsM+uEhnnB2PXRo1I7o9ZjLP7ncir5+b4un8wLQwO
 MEe3olNmahREnVUm5NPnTaxPltLeGT0pt6JI9dC8wustlpVeuSj+jCZWYzu3VDNrlThOY7Ct98/
 JsmWlJT8bSdk36dT9UNrB0r+0XyDTp6UXwk8occefJRLTJHoReqkVB4p19kM205IDOENl0xS4+w
 i5JHLJ2/GHW6OMt2OSSMhjlNacPvLGJuGurfLSOePFOtLMolXxl0j1vPU44XXL6KQDIk3O9URgu
 K1CVxWyWx1/QfyNdUn72yui+r06A1EvSsWe19z16E6ekQE+0d4GX8z+uRwOWaCHwc9r2X91LhTs
 zj7YMbTkTudRPYqeXs/J1ZCU73VvuGmYJXYoO8E+opdHd5gzzxwVCWih7oQSB+mbe7v5TiZU8g8
 FtYtS1pfg8YIq5D4JeykNvLx7TZzQfJxF4qLP7Rc3wu7HnIEO5KlEAPG+HjgreG3HO6sDp9cfNc
 8QvNPgvO03LdqF2dwhssoCg0myCEjdCamvxRiSbqzRWkE09RGhxj7ExApELmUcbqeGyswRBPAHy
 GEu0xjbWQ4zrkkbQikWwc8xbEJ3YcXj3AqQWOwuj/l6VZ8VhhVOqHzJiRUvCvFDZXNKQYv0CAXR
 ZzyXwjveXozg==
X-Received: by 2002:a05:600c:3c89:b0:4bc:21d1:6aed with SMTP id
 5b1f17b1804b1-4bc34d7db05mr142654925e9.24.1797264244526; 
 Mon, 14 Dec 2026 08:04:04 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c6d9477sm10917815f8f.28.2026.12.14.08.04.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:04:04 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Mon, 14 Dec 2026 17:04:34 +0100
Subject: [PATCH v2 4/7] doc: pdfdocs: adjust \headheight for fancyhdr
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fix-doc-building-v2-4-6c7ed0f476f6@baylibre.com>
References: <20261214-fix-doc-building-v2-0-6c7ed0f476f6@baylibre.com>
In-Reply-To: <20261214-fix-doc-building-v2-0-6c7ed0f476f6@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Julien Stephan <jstephan@baylibre.com>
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

Since fancyhdr v4.0, pdfdocs prints the following warning on every
page:

  Package fancyhdr Warning: \headheight is too small (12.0pt):
  (fancyhdr)                Make it at least 13.59999pt, for example:
  (fancyhdr)                \setlength{\headheight}{13.59999pt}.
  (fancyhdr)                You might also make \topmargin smaller:
  (fancyhdr)                \addtolength{\topmargin}{-1.59999pt}.

Silence it by adjusting \headheight and \topmargin in the preamble.

Based on Linux commit aa872e0647dc ("docs: pdfdocs: Adjust \headheight
for fancyhdr").

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 doc/conf.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/conf.py b/doc/conf.py
index c634e83b815..c2f8140d722 100644
--- a/doc/conf.py
+++ b/doc/conf.py
@@ -382,6 +382,9 @@ latex_elements = {
         \\setsansfont{DejaVu Sans}
         \\setromanfont{DejaVu Serif}
         \\setmonofont{DejaVu Sans Mono}
+        % Adjust \\headheight for fancyhdr
+        \\addtolength{\\headheight}{1.6pt}
+        \\addtolength{\\topmargin}{-1.6pt}
      ''',
 }
 

-- 
2.56.1

