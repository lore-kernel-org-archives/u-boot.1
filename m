Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0FA606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 16:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HgoL2kUL;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=K0Up0x2l
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7AFA2810DF;
	Tue,  1 Dec 2026 16:52:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QSYmYGgLnMDs; Tue,  1 Dec 2026 16:52:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D0940810E8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796143938;
	b=k4bGjkWblAYefCDrIypCGyMMTi+EKTzugmQn7EysoSwcRF0XXJdyp8UpBfjA1AQXJfo3
	 Q8EOP//hLNACV6s4y5xb6dBcwn7LwqAB2X7O/kOSQkzgSeeWOnorMlA+gOj5EEB4UXIkG
	 BuYcjfFZslbxDySRN5C4CaDo9e32im/qSTL3whlMRhtGMAN39Y55yr/1uiKaVZicQl8gD
	 TanHUJPs4yBnQqUwuW2cpD8SADeGgKu8frbv2RqSHDzfMQNngdPh1R1gdLdSNcSsCd19h
	 MdEMjhOEodj6bi4WUoVub0NZQAMggYc7vNnqZJmQFIPY1kstCyO/DzlmWVnUhWzFsPQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796143938;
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
	bh=WL1CqKh95iJD8qWZtDnn3Bn21tiKn5VTl0M+/HQVzrA=;
	b=bSCtbdfjIDPQpyayzxaRHPM86UR2qAfKR7gNOJnAkmir1cHjz+5qYDyQrlGEGHN/Nz1x
	 /PRzKIA/7jy6dRax42977sTnUnZxvybbkqV6OJvDz0jCHEnNzlOy/oUxgJsgEsC0AQW3D
	 DVLlw75RpUQ3vW1QUo+e93K3QwZvCvhOwHvxoPROnNrBoV0G7J+iWfpuwAkw+pkT3XlkS
	 WVzDOdBtpIdBdRf5cMWmYdb7KCZQGMGL2Z9+4TzGxLGEnZTvrymbvpxDNmaQSF1yR2j/Y
	 5q8RMrm9I6XRoX5VnhERttcTa/H+dNVAKxM7YXx6DZDl0NjDWt5PAWADXQjHpTV/YtA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796143938;
	bh=WL1CqKh95iJD8qWZtDnn3Bn21tiKn5VTl0M+/HQVzrA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HgoL2kULnUaEG9Oyf/vMgxufoUmwvsnF7fwSUOy0KbSPJg+V/Ei5Za37nGrHiiITu
	 BIGC7F6859oONdjgTRmmmJDWidUIys1/0SaldNm2m1t8Jm1Kmg1aswNQtHynN9OJwK
	 14S29C9LHC/wqeKqDWY+gYltYr65kaEmGRr2I9tuTl3Vb0Ijx7iO7how6d9lwVetHI
	 ld06XpOo6E1+vOh6qeRTDi1rI/rIt4EZc22xAlq6e5sOhhfHandT3uDFYxu1oVYqZp
	 OB+AVHLtRL+yBNl5GkFDM3UzduTz3bbBYNMSaPDLLEOb/A6djOYRSpm2lCGpj5/rWz
	 yF4Y1DlGbHJRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D0940810E8;
	Tue,  1 Dec 2026 16:52:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4878F49E
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3AB674038E
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 92Jw5FDpAJb4 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 16:52:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A2F1940384
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=jpanis@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=K0Up0x2l
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A2F1940384
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:14 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-491846221ffso10563885f8f.3
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 08:52:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796143932; x=1796748732;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WL1CqKh95iJD8qWZtDnn3Bn21tiKn5VTl0M+/HQVzrA=;
 b=K0Up0x2l2ecn/LeBdEIq7ppEhj4Cz3UduSLXIU0tK0zYxnyevTNFL4hOniSSd4fWnm
 1fUnzqYvJ3RA7Kbx2WM7s6O1UQ/ed8Ffk2ZCNhn8ady1SvPTzWgvjuDdIAUKNBjjUpa9
 C4O9O1AKLsnXmVxM8HO/lBNAMFok9zZ7fvw9mpy/Hzl924uTAw/ULvgkxDCvKJJLTCQ0
 sZ8b/VZSlZN80Xk/rkqlqd4TGeAzmgbltIwpXAZlZd+vPoObejdahUmNrq19Rri4037G
 Sux9X2x1Mg4W0Or0opt1jb0oBwsMIztbfW6BcdH2e7d494uPO5/JudEkbREAejx7fY8v
 gQbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796143932; x=1796748732;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WL1CqKh95iJD8qWZtDnn3Bn21tiKn5VTl0M+/HQVzrA=;
 b=ozgA8GTC0X8Re2fBrf9HBAg/03ZeuJxtOx++IHzd3PxxxNA5C++M8uNxISsP3ZTizK
 qMhb3ZMJsAjXRPCNF0Frn4h+UY7kZlcFZHViLBS6/PwuTyArJ9A9HrovuVqq0JOExuga
 IThRLSwjjxC7frcH20wj3B1aEMAmjk8pAyNjhZqSkXNfSll7PeVU0BaA63gh3EH6wjrb
 fLtjgprZ/9z+tv8EcPYIFy5hbrhDyH9XKhVhsaK77EaICf3tGkd/ar4Q0cwMdJwYiabk
 81NwokmRNCpe9yXY4i8Uz3M8y5U23U4z6PSwQTOf63+KqPLIkyVgJNjWPSk2/GI6yxtG
 cmLg==
X-Forwarded-Encrypted: i=1;
 AL+hErF4cMYPPXFbuEAVi4sNrrr5HQ6kyQNSCTNerS27UkOj7MZ77+GdpBJeSZ7FiUx9JgZJgDmBAwU=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+ad9hkJAeKLj/mAEwI94FY01JCH6vLlFymxDAqpVpJ43k0boFe
 XBEbQijsPMv9wUg3IXlL3lH/i9mvLl7re1vRWBMUdTj/Nr1yClDKLhN+/1oy0AAFPuA=
X-Gm-Gg: AZFdTZcMLpK3Sr1uMUN7K3eDgCP+3s0TFRvcMUjb4ftpazHsharCV970OED/plmyZkL
 fRLcDkEf+0kcZyTpDoKTqtHnSPsI4DqoIvF6HiFbnhn9FNm3nUju80deyybiwVDRRMJzvZbnnwS
 1w+bI3N9hF6IL87uar6Gve40rhyt20i4Ah5sITfLk5YFALf5wqAiqgxTM0rqU5mtZZapj7j8Vxk
 fdU33UTHVdkzwmuDuNQLVgmmMFVqfjecPH34ZHFgPCAbH/UYvQEZ1kaVlNeRzjzfNM15H2jfnMO
 BJfC5QA2Gm5wKNISuW0iJaG9FMe1AI+HEUmWesjZP9NB+TRbtvTL0bC6GxSNTnc3XRIcw4j60Cf
 knX5hJ32qgS7Ai3oMcSGZPxJ8An6B9d+R0OaamhWW77cjsNt8TRybt0P24nTaioL8QgXX7wRuxC
 c3phdHbPnZ9m8XIhy3yLr40LRaAMkONRHPWg3AkqHh/E+2VdqmAoDA5LBbgCaWr/AQeaSk1PWCj
 OZFq0jVX0XWsFVny5pKBdvo4UFTqx9KM3uLNictFAJ0A2Z2FZnYEzsao0SIwPt/D1Bf5Sp+wmvj
 9hMf8p4fT7Raa8XNOn1xx+I3U51co/DqPkGCnG/FqUJOkOkQBodEaPuszfg2jzRAYDtXqnfwn3m
 R+cg1PoWCZHv92qs=
X-Received: by 2002:a05:6000:29d5:b0:4aa:5833:c0fd with SMTP id
 ffacd0b85a97d-4abb58ec23cmr43713278f8f.52.1796143932128; 
 Tue, 01 Dec 2026 08:52:12 -0800 (PST)
Received: from [127.0.1.1]
 (2a02-842a-9e22-0101-cd64-f814-bce7-9eba.rev.sfr.net.
 [2a02:842a:9e22:101:cd64:f814:bce7:9eba])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4abbd84e661sm66881165f8f.18.2026.12.01.08.52.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:52:11 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Tue, 01 Dec 2026 17:51:22 +0100
Subject: [PATCH 1/6] arm: dts: omap5: Add missing reg property to qspi
 flash node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-1-c4a23003593e@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143929; l=670;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=m1zWTQh4JpOXM7i1pEcViMiinQhJsMIbwzsryngStJY=;
 b=axVDCY+O89t6+Xy1HG7fflQDLlPfQv+4dC6KjM1rlvMqhGZ+ywn4gaVkzGe1gEdklAV4/6+nz
 cuIqnCGPZs3A7Il8oP40Tonwi1qtZ4DRWtwV1HrIyDtxLJKbjZK99Pn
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

jedec,spi-nor requires a reg property which is missing. Add it.

Fixes: ffd4c7c2ecb7 ("dts: switch spi-flash to jedec, spi-nor compatible")
Signed-off-by: Markus Schneider-Pargmann (TI) <msp@baylibre.com>
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 arch/arm/dts/omap5-u-boot.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/dts/omap5-u-boot.dtsi b/arch/arm/dts/omap5-u-boot.dtsi
index d1de2e7c85f5..f9c42d1f6321 100644
--- a/arch/arm/dts/omap5-u-boot.dtsi
+++ b/arch/arm/dts/omap5-u-boot.dtsi
@@ -71,6 +71,7 @@
 
 	m25p80@0 {
 		compatible = "jedec,spi-nor";
+		reg = <0>;
 		bootph-pre-ram;
 	};
 };

-- 
2.43.0

