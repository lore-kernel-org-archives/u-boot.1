Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E335606A681
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WKxwyUqa;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=KaMLQKaN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 67F3C403E0;
	Fri, 11 Dec 2026 13:42:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TfvUs2XUGuqq; Fri, 11 Dec 2026 13:42:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B3C2A40AFC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996521;
	b=rC+uJb4oqkbk+95fXb80e2ee8zRX5XE95zY1nQ6lAGQCONRdO64cB9x582TBpcqlRbjo
	 UMwWobJKSWX2gjrBuY8zweCWkfQ8yb+Jn/F7B0zFLuEqhqyOGvOi3Iw5RujtGUlLbQgQH
	 ECe9mK0cgT7PnBPEye1iOmGXBwVgFRXu4th2BiRjoIFCaYxvz3HfW0uul/Hwpj8pt3UuM
	 pAP3RfrSgegGGhNNJ7vPE7O4szcvIFNxtzIgP0IOcvGzJUzVR439wX7bkq2fyDHi+11rb
	 1M5xr1wwMB5WSySas8oeYJ8ClBGFrceW1kBh61dFWXw1OEWy7iLvA7Xdkm1QRghhs9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996521;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=SZmzi/3kaq4RsxlhiF/YJNtTFFfBXa6LafJSJ//FYhw=;
	b=Ftnt9eerqzhOREN1kehhwaSILTOh8Qz0M+swnofLnHp7D5YLLKJuv2Vvh7iR2DTuKqUr
	 1RGYFw3L44B16ijwgVc4gdNoe0i2fldQ1bdBRAuPI7630uWp37y+dmj3MbdexSDzuzxy/
	 vtp3CvywqD4WGFjKxc9A9vXbJ+KYQ8M2CudVdOnNyiPyqj4wyjFzAxCVONImZyOYID0al
	 6BypxUEIskbP618ZzIJhH6ocLR9IBx3+BxvSKfgfNOwmKuSTnWeNGx8OOtiTabcaexkYe
	 zO2A41iyWT5SDtfLMMLJW4E2Mng5afGUdDJi8jHgWLM5M/QmCNucbIHtXsd1w6e+Hcg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796996520;
	bh=SZmzi/3kaq4RsxlhiF/YJNtTFFfBXa6LafJSJ//FYhw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WKxwyUqav5mYTykISk8Oi1xeEVhW0uwOhALdV6GKvEwrP9Vz+mru/WVotN7rIbITC
	 q1FyFMwm7rjs8clS78jhfXzGRGjPvlO04eF5769aD4dOF/UR55HlDEFz4CFwKLhV0O
	 g36mRPyf6y15Cv97KiyzJzCtC9/4WtxTgeTPBMjM0+t8WlT2iclJnVT3LMgm+xyfPb
	 gIOiSL7GrMe1xxkXoBKE1HKgoFAiHDuEhG8TlShe+3fEz9qXCoMCJ90G95Y2Gi4wY6
	 Ib3aqIWS5fLG/K/qfS3voZn3fKhagaUhJToStMUvsvcLq3NrhxVLKU33bXdjwX7/wT
	 n3OsZ+d6Qvbfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B3C2A40AFC;
	Fri, 11 Dec 2026 13:42:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 220172FF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:41:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 074F160627
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:41:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k3_WWDyRGmBt for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:41:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5DF4E60623
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c30; helo=mail-oo1-xc30.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=KaMLQKaN
Received: from mail-oo1-xc30.google.com (mail-oo1-xc30.google.com
 [IPv6:2607:f8b0:4864:20::c30])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5DF4E60623
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:41:56 +0000 (UTC)
Received: by mail-oo1-xc30.google.com with SMTP id
 006d021491bc7-71c451c1efeso694710eaf.1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 05:41:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796996516; x=1797601316;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SZmzi/3kaq4RsxlhiF/YJNtTFFfBXa6LafJSJ//FYhw=;
 b=KaMLQKaNdFYufhaQeXaTQZjju1g7M+acx9g6uGl4wXq+5b566/vlIH267DM6E6+Zqn
 VRB1/w1p6SDnb9uTMx5fNp0SdPmJE2Vxq2d/mVIS9tAdttCZqsuaAH2Za6M+ngngDirL
 W6EfFxXWSHhpUMScEkerp4ywdIQ9ZbPqxtnIg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996516; x=1797601316;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SZmzi/3kaq4RsxlhiF/YJNtTFFfBXa6LafJSJ//FYhw=;
 b=Rg71cSLEzqT4iZtAYpsNm2jxBScyK01CesRAZapX6PxgnEh+f9+EQsHqXd2Bhu0UmD
 i7e6Jb0UyFd0xoqBdHr9jVeZ++Wx2Cxm0YL+rnqVKctvokP6BmAk5RARydgtC4T7voWo
 ofRGS//x1RpNvdkYN/qIQL7gRegYbUb9SbS8SSCykih53T+AUVhn8fGNP5MiJ/AzEv/7
 vK8Rc6Yqmly3o3AmrXW30nMpsHpiYrHF3qf/a3qORKIjo3Ln0NbHAJQlFKjveyDth37w
 RelmRJXA60g31ZOk/x+LCsbFPOFhuPkI9tnHkTiK9Iwoger36eZ8SBBH3FIVE3HxqMZp
 SGJA==
X-Gm-Message-State: APuU4Z/pNoiDf+T6yJUv/zFL7U5I+NRLHBHjEKAz9aIjpjz8VmQ3FWm8
 0tcCT7ftsQShkY0uzBPJWdfEkcXX5yuNXhu/fKpde8MwlSx9epcJdx9UFL5dclF06+cGuBmn1Pb
 WUqSFvuDvbWPH
X-Gm-Gg: AZFdTZeAk2XmkahcIRRae4w82cYyUAlTO/Ah4MIhp3kXlnN3ZZC61/uQi4qv5gMX3zU
 MU89ksWMM8s+WUOOw1yy6weog7bhg+c8+Xql4om5FWOOLi288CpidF2TUVyPSpj/qFL2u2V6T2B
 XBNSHp5ePADU5mJFnCEoYMERgMIbjrT6jWzT6pLiYejeekS4g+mmP+vYdJJDzaOMYC7GGd1qbyr
 SoEnVfA/pvRYZtNLC4Qw5h8UOhH9xwp0Swb2EK/VNn2nICO7Qbm2Z8Zs/FJE9cNHmW54RLpIcEU
 e12eZR+5hDnwnqf0aYHya0amKic8hU9D1Q+Hk5+TiIJCMfjgd1jID1yiUnVYPqp2LAV6i+LzMAg
 dUzh4ZwmiIeOkBT9rhwyXlkqF1iJDeWcUHy/I18lh8C8jKq6Yuk2VYU1NkTcCTN6i7Pb7RU9dLD
 Oq7CFqas3vnLaKaFJUH/qRr1d1HGKNIIu5htOHWPYXXo9peF4i6t7cLxdfzDVvTezb+G50Hi4NV
 5FXE5jf4PQHk+u+bmjoJhPik97OVg0bMTXJ9CyK69i5jLlgdlbjEJRD8YjBs4oehU5neVfgiKnI
 /V/8MryZ8lUQGp7D91pGHVTC+UtDbYeLSzGhwpIalJp9sa1XgHVlaSFnOPCXCumQGmDam6tcCEW
 N1QKbJqiLNC4CpmSDDKe5Sm+XG4H8Pl/rwnY54SMYP5HuYTZgmgFkSp9XdmjjazA9CnBigLf8+4
 b/lF0/XTsvONlkO47lgai7TA5K3glojf1xATHgyyFlsA59wT5/sww=
X-Received: by 2002:a05:6820:f00d:b0:71a:d6ae:500a with SMTP id
 006d021491bc7-71c4cf46c0amr2019436eaf.46.1796996516028; 
 Fri, 11 Dec 2026 05:41:56 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c507db1ffsm1806227eaf.13.2026.12.11.05.41.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:41:55 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Peng Fan <peng.fan@oss.nxp.com>
Cc: u-boot@lists.u-boot-project.org, Alastair D'Silva <alastair@d-silva.org>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
In-Reply-To: <axfnWkApN6ZF95ng@nxa18884-linux-1.ap.freescale.net>
References: <axfnWkApN6ZF95ng@nxa18884-linux-1.ap.freescale.net>
Subject: Re: [GIT PULL] Please pull mmc-for-2027-01-rc4
Message-Id: <179699651536.3257987.2229539785530514165.b4-ty@konsulko.com>
Date: Fri, 11 Dec 2026 07:41:55 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 19:17:46 +0800, Peng Fan wrote:

> Please pull mmc-for-2027-01-rc4
> 
> -------------------------------------------
> Fix axp AXP318W ELDO voltage mask
> Fix axp AXP318W sysreset shutdown register
> Add missing sentinel for snps_sdhci
> Support Synopsys DWCMSHC for snps_sdhci
> -------------------------------------------
> 
> [...]

Merged into u-boot/main, thanks!

-- 
Tom


