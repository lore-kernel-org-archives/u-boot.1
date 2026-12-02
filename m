Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C69FC606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 16:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gqR97duP;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Hkk4GxgU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 96B63810B3;
	Wed,  2 Dec 2026 16:47:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ekHwKyjpXBe7; Wed,  2 Dec 2026 16:47:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0101680FFF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796230075;
	b=HjYAOOc22EX/WOqvbuFYDD6q+vtOFRZlokXMF07pSUcKdAKm6a2uekOLOOW6/hPhKc7y
	 ciudya5X8Xd3HC3z/3uAomDQkGOinMEvWAo+QnovsqBu/tDADF2+FJNCGYnBM6s1pnZDX
	 sFWIRw+ckBdxfgd/Mw2dGPCg95yFRQ/97dcF7uoGAtS1ChV/Vx8OfdIP/7yqGjGefv9UC
	 ZSmtuLv3KflfBsz2nm3CmME8PS7McSRns8ye8NQFwqscwY0weuwxVfj0WL9eEdLTaO7a3
	 ZxkfRFLwpSalQEg6ppTrDrgVTVFLZRsbz/eLN/7se8Zt1pN6ycIFRCLgoy4Nc9+zG+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796230075;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5JEXnoxSjYx240r2p5rPAuqxLQH3KBm8XiYGVYQLzao=;
	b=iLRe4PwhnepK7GaQlf6FeolGPRKDjgrFqa5i4vnglyLT+Ed0dFUTdkyjvrspK3mq42uN
	 I7NNxvXA1HBRtFkwR7g57dHK3rPHCYCrsJebWaCFIKBg55Xa4XK2gDCxmybAPNoPYy3py
	 xTYF6z3fHhQKFq5nbyFe7SkVRq/1nmnoeqc4ebInXbx/nFsD1J/yE1dY1zVEA6VT/Y2VH
	 K3S9zzP4kXJh7pIteBgg5CzpdAcyScEUphkAqv0x5oBp/FkSD4c5mQMuIF5gqt7BN4RZk
	 KhFInauLFc0IM54n2i4d+9NcGF5souhXWz96GKAz+XokhkCbImm/7B9RsGOomBd4vRw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796230075;
	bh=5JEXnoxSjYx240r2p5rPAuqxLQH3KBm8XiYGVYQLzao=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gqR97duPSCK4SmN7m3wRdO9QS70/GK68eObraN6JJVVMX4JWfK5gJ2ZJTwgTXAfAY
	 buzH5YGoDw6h806udVg9OOqBbEwwTXMyl4eEtg7fBYOWwcAFJJ2VONolWzKglZZOBB
	 oFYtUwc1Qt46LerFY+llZZwJI9xQETGvyZmwNawD5AvxMglDlVkoKM2Y6MOMpTKvA6
	 qLQAulOZhlcE51441NctlTMss2rCshwlUI+EPiXlVEQmK7ryWaIaLJP3N+fep5B3Nv
	 S31mubXwp+uHbnAEQNydY9/HXTaqgsRojosLypQ6Xbxl8HGsX7aGtyfBTjpZryCcY0
	 RVwOLiyaiPwKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0101680FFF;
	Wed,  2 Dec 2026 16:47:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B1472BD
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 16:47:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 114EC400FC
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 16:47:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8CUV1-jALnDT for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 16:47:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6AC6540012
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::329; helo=mail-ot1-x329.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Hkk4GxgU
Received: from mail-ot1-x329.google.com (mail-ot1-x329.google.com
 [IPv6:2607:f8b0:4864:20::329])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6AC6540012
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 16:47:53 +0000 (UTC)
Received: by mail-ot1-x329.google.com with SMTP id
 46e09a7af769-862aca1ed4dso5065356a34.0
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 08:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796230072; x=1796834872;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5JEXnoxSjYx240r2p5rPAuqxLQH3KBm8XiYGVYQLzao=;
 b=Hkk4GxgUt16DDZfkEWjetAWtONqfaaiHI0lSAVnJ2bxChqjdi9OK78e3CnUSr8BDWw
 6u8tw4IBmMM7owiNDLJNBs6orhFkQjsvjss2VBhiZzCX8/Ycl5j5INx5qL8GuaJd9CWI
 p6+yXnLneYi1bSp8/siXP3jtUKcTKaT18+QuqMdDrQsjSRJi3IUpCoRdpJ5Zoy8kkS/U
 E6fgewc3sbqn61pQAoATIcgWo1u6qKQbQm2lzT0ZZPWMHH3qL3i8vmAcdpE0l5FRa1yr
 wQcOKRBJpO54UKVHIWV/ZJDcARCobONPrnNn877F7VP/Ce3kbCngdZK4iaUyt24xEEiK
 eVbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796230072; x=1796834872;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5JEXnoxSjYx240r2p5rPAuqxLQH3KBm8XiYGVYQLzao=;
 b=i5pzyhAtW8aRLgex+lsY41qv971i50zvbrKfV/BE4tNMVMakhaEnCsTBTUqVLpm1QN
 GmLRvp42ElHVkrRE8mVH08evOFAhZa9GxheJBr4GL3h5CWJ2DA1R6Uwi6M2LNiRTrRO9
 MUDUbWh/k0Y+lXwmS9U8i/V5FmPaaQFY0DfAtm1iAa92uSvgKp3DHkEqTpqx14zy7xcN
 MbhHlNcBXfGyoh/ZEeVJJD5cyNChRg3f+1/DzpTjKSjuTmDnfwWc/rIg4vAGRZYDiBaE
 xlrSaWNeMRAPH6sDTx4fy/P7X65CD39ArICGdSuKpsl5F+H8HCIrCG2dXRwzIYbLPBf4
 xMmg==
X-Gm-Message-State: APuU4Z/4SF3ccnwVQQ8CcJLASVc1/lea07faLKXyDzOv7AOIzqCrMrR3
 gBIOX/IeOrxVc8ItaY/FRWmBj5O3bZvTIAAr2XfiPenOkeoK/hsMTycRxNXeGoYHWPuTQngToLD
 8d4Ng
X-Gm-Gg: AZFdTZeCXvJwOJNMQFlMZjQ8sBc0kiIvmQPmsfShobmme6An8Nmj/twpBnHujoetvhD
 UGVRuSvf1rzPD9A6KxLVPWP0y/GVi8uKGmB4KgbDSaPGGrFVI3JnHLMrpYn6Wpy1VLAYKcvx5wS
 lsXvSDlO5VLk/BLKKkXMFcSOXf7buikSx3fI1cpmw4KhWmpbM1Wsa/UFkrUQ4xlgKATKXzI2kS3
 bUYtBx1a7n1/eGKOqxDuxExy41YglZugm+DtlrkPeY4FcT5seESX2gII2FZDkvN1dvg5zRszN0R
 LZY9MonlBdf8wKuzROicuSFqHzwOysXQJvfEOY68z5HpnWwYHg04PvKkn0xM5kSzN6F0lamJY/e
 9cRtfrI5etO6TwBmobMSc+YjFUiTZ5uI5IwmpOPpQ/rFzeNA9q6Xm6FwumZjQ0mjQ1PVQdBFPgR
 d0JRCVWmZO9U4SOxL8IzDHTJTnBiaRvObjsQWcOx0gwc65tdstoayc2OkYMKG59INKpRdWXLGAN
 mQswepLe3uPUavSHGfMwjfgpWnBuSwtKurIAzJx5FisX82/nBJgMyrv8XIk07I27NkNaluxbBzU
 h82rYv4OubfjtvKQ0rq+JemIu3cwYd+HnQ==
X-Received: by 2002:a05:6830:34a9:b0:81b:864b:7f02 with SMTP id
 46e09a7af769-863152c7008mr46254147a34.2.1796230072399; 
 Wed, 02 Dec 2026 08:47:52 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:9b38:c71b:5132:7e3d])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863168bdaf7sm30456237a34.5.2026.12.02.08.47.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 08:47:51 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
To: u-boot@lists.u-boot-project.org, 
 Sergio Prado <sergio.prado@e-labworks.com>
Cc: alpernebiyasak@gmail.com, festevam@gmail.com, sbabic@nabladev.com, 
 uboot-imx@nxp.com, marex@nabladev.com, jeremie.dautheribes@bootlin.com, 
 trini@konsulko.com
In-Reply-To: <20261117093953.3812080-1-sergio.prado@e-labworks.com>
References: <20261117093953.3812080-1-sergio.prado@e-labworks.com>
Subject: Re: [PATCH] binman: nxp_imxcst: support PKCS#11 URIs with
 percent-encoding
Message-Id: <179623005341.3587699.1079610285243868089.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:47:33 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=351; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=4feWgA88WER/YIFL/bsRKcSGgKHEPHTYHJ9a1ClKOWQ=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEEuv6+L9Cn0m8rfOn1gC8bVltP71qk9onVSig
 s6oMC8aYf+JAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxBLrxYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AIqAH/0+TYgN6scgALOIP4ViD5z9yUTFfDi6Wz6ccrT0
 qNU6k5CHSAq7lgBYWg2nS5/xkifmX0rUelJfTYskh+T1skp2EJW9mI4K3Q0TWkjIVnebKoTb00h
 QzqPmYh8NhY1Fek/Pbjvk0SYKdia8cAHOzDMPV/wb30dz37/6mwgzbaCG/hadsbD943MFigCISu
 GpyL/jCz2QmOWTgg19UFSZj+3rPek1rW1pYOKSi3zuxD2VpC0Gh2jDbjgZCR06Rm7YwJ0aHgTZW
 wVFroAWzt5IIud8+gXGIpxTFRvEACIIgxXuBDPcFn2ET6E9IZikYevXYEMP7KG1T189zuYQa5qD
 MrSY=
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 17 Nov 2026 06:39:53 -0300, Sergio Prado wrote:
> binman: nxp_imxcst: support PKCS#11 URIs with percent-encoding

Applied to binman-for-next, thanks!

[1/1] binman: nxp_imxcst: support PKCS#11 URIs with percent-encoding
      commit: 3868a2ff763cfe44307f881bde8db999fb8a8924

Best regards,
-- 
David Lechner <dlechner@baylibre.com>

