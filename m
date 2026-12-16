Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD5B606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 15:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=z5nUTdVH;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rSIB6eI5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5334381FA2;
	Wed, 16 Dec 2026 15:20:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MJhx9LJtf29q; Wed, 16 Dec 2026 15:20:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 850398212A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797434450;
	b=Bsbuo+6tR4xfltYakxpqsg326vSmSgb05qYqCkgcjymGfoPPWHVvbMvqn1mHVR0lpN4d
	 N5D8q4ehLZy2eMvFLTfS5hRPqZUSqKOWDj4CPIfBb7LIvMOxO33zVopi3FrZa91hqdF/N
	 ypZuu3NutDovZhrcibDjOlgYrRNX5yfdybPp3jXTwiXohnMs/As81MXZF5gF5Y3tHcfN2
	 Qipd3guGjdSW6HdXojK3KWTL6lb0B5I/R1GpC8Fi594JDzE5IsCbumMG9/flWaQSKq/kn
	 97Y5LnwbbP7DxEd8cVBjPR5GmUnluHc/RSEwqkfMTzoy5LB8MgmlS2fXlGRGfeNyGOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797434450;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1EBSkf/9HjdW9X9TXxzy9/TTFOSmqQDK3mDx92hxhTU=;
	b=MOjWbiAMBIpiYNYHMFD3gLmONLoFoNlc4ywt4ZDt9SUyyg1gMxjZ7x+qpPNXVcAt8a7b
	 Yqbb0vROqKRZQcEWuMSOwpbXZLNjPvvr1YaznDJiCXvDlKHop3S65XGuFGARs+oEa5Yk1
	 2YtSz0g+vjoNe1IS6k1iJMpizdlboBMgaPOBfKIdXvl/undTLG+QLk37Iyl5h7MLKgD0U
	 WP1Eet1pFV4gOs9r78BksldMykuX0Z5Eeu1Rg7e0jaIPuIgq4W8ZjIUQi/naF97L7sXSq
	 3R5NQuiAFB2xQmORzlA3lj/33nbjPmvTWUanGZWOfj8NGvnEoY02nElBW6CSy+I9FCg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797434450;
	bh=1EBSkf/9HjdW9X9TXxzy9/TTFOSmqQDK3mDx92hxhTU=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=z5nUTdVHGvhFwUAGFHfZTBdLN3TvmoVZNNFixehHqnOADXvk3QWnjUC/QeMhS1hLp
	 lVxnGHxiy75RywAxVWOHrrTKWJ523hlzE+ATWw4lG9PffjAl0qsURiJKJi4UTfJ/91
	 mtcRFCnyx3xoIUyT7D0S/EOacqHVia7Ng3eXBhMvwvdOHqPwhmqypLZ0m+K+WlVf9k
	 c4VoF639tEXSXdsvuNnNtdZ5FXvhkQefTNmov3jh7bRcu16Lso5rNxHZwW4SBs3UzA
	 +XF13xsvWeRbNmsPXBLFY6GtihbMeSUGGRZ2G6WLoDShvYeVoCPkHsz43r7awcjF7s
	 pd0t5nQB7KGfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 850398212A;
	Wed, 16 Dec 2026 15:20:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 20ECF4AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:20:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 05550405F3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:20:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v48w94kuX-GY for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 15:20:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B827F40150
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=rSIB6eI5
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B827F40150
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:20:46 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so12564945e9.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 07:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797434445; x=1798039245;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1EBSkf/9HjdW9X9TXxzy9/TTFOSmqQDK3mDx92hxhTU=;
 b=rSIB6eI5BS2uxuoYHd9GJzXJkiFHBubehWSmVjg1+mCXcJ1Bv7qk0s6H8E4/H1M8CO
 WLBwNIFEtyu3oGDWEfgqq+mlyG79UmmVlb5sFTZ4yA72UzxdK92Byny+yDsMcPosYjCX
 z5Ha1NWu1z3OAVKzJS+NUk0XDDV3+GlYypZjGhxiIcpoXAVOdqPGxhptFyzbLiT4Ap+f
 KXkaaDM0OwN3m/zaQ9CTynN9XJmear74H/kKrG+hA5wxH0YGOOlrOmZViQnatvvDRUBG
 kGWuoHNakya6JnwG38rlADCqTeB9QVJiTYmA9GXooG2+WchEi6ArQUSDOzStHkYlKlIs
 /95g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797434445; x=1798039245;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=1EBSkf/9HjdW9X9TXxzy9/TTFOSmqQDK3mDx92hxhTU=;
 b=e3WLDZ23MrbtpARl+9K9X0w7nPGCKvbE2V2IjWWnw5pzppyTN96+YypSiuWn9x7Yup
 hN2yQFz/9x7Lpvl9MavJd5OPGCACXEmI/eANcrLeS1g0/h+boS6wgz0Suox3gUt4bi2O
 duoeS1QO0qqrjFIL28hWJfKD1LT5tYLtUhHllTn2vobnL4OvFmjrOVpVYvYZW34olk9n
 OCDVgDmvFrS7lxjGzlMis9CsENa9dUmQye/7KDY1GFBB51jpIr5OHU7qn18yLwwjHYyU
 wt95d6GaIlXEu2ZJslkIMsuiq+0g1Gk5w+Ge9O1W/52YfHFaGQ6/rsXZqmOBDPm1pQLz
 uHbg==
X-Forwarded-Encrypted: i=1;
 AL+hErFDEMQn//F4sURvgCYolZbFpIzJSf1AFshmJXWbSWV7q329hRTZRaJMZqKl3CQ8R+F4lC3LinM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFqT1xu0natKGrZlnLvlJUOKtC8neq+vFPbsbOyk+HW/jJuNh5/
 H1SdcBc5lXoSvCXtmY/JdwVgDBedv+LUZ3aAJy5KjaImstH5yfui7uD7El3j13JDt9w=
X-Gm-Gg: AZFdTZfL9r5EHgkl1APy0NmpSPwu2hOwHPJUPt2XiO/JHjCCfHlyMZvzlbH44SVkmS2
 PMeYXf6tEQpHYxmq18JINTZ03Jb6sVhJqlDH9hZgcjatS5QzgupMMS1yg905B1t3vY7kRa84HQk
 1qcZbg7h8Xs13EG1jGb8Ij6gm+k07QmmeOzUz+n70rxz9QX6GOYwRnD7nv++wRxjdKVZv1H2OYf
 UI/4daC/JyCFXd+OfoL3wC60E0gl4Hev7xKbNPHX2wk7G/Lhcbdmb7WIEHVNbzs9GLelTvsDgH8
 5LwlQ9TIJsWyuSYGUHddX95Vu/t3D/QKEU51sj/a0Kh1h/dLB7sOrDFUVmXdxixdPp5pin6ZP/L
 cMtIaCSz731hCQzCrdFHwP/DREg+HVB9522wcbvHmy7C7ska5iV+aFROXUGpt1m0Gzmk/ziEz0d
 A3HxXb3WgTY+x8Gh50+okGcvNDr5K1tBVbvKZyQcqY1ZMGgiOvuOM1jNBIKIMfiBXjgdS+kMto2
 06NV/DOfoU/het5NE0FyBRPYavwuoGH2Yqugta+glSUd1LKYyU1lws6Qufq509fFIRecqKlBcVh
 7Yjg5fcxBQqIBueawcjLYnIwk76IyitM5sFwQQ7bWOXeY1SFBZKcwDrzwN4JNWQbi1YHlvUd9JE
 d+jyAWM7qykhFeohk9g==
X-Received: by 2002:a05:600c:474f:b0:4bc:2f60:29e9 with SMTP id
 5b1f17b1804b1-4bd92d1e442mr55068445e9.18.1797434444903; 
 Wed, 16 Dec 2026 07:20:44 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897ce769sm216739045e9.15.2026.12.16.07.20.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:20:44 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: casey.connolly@linaro.org, sumit.garg@kernel.org, trini@konsulko.com, 
 u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org, 
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>
In-Reply-To: <20261123084937.3936584-1-aswin.murugan@oss.qualcomm.com>
References: <20261123084937.3936584-1-aswin.murugan@oss.qualcomm.com>
Subject: Re: [PATCH v1] PCI: qcom: support PHY and reset GPIO in Root Port node
Message-Id: <179743444419.2407626.2003336621600060692.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:20:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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

Hi,

On Mon, 23 Nov 2026 14:19:37 +0530, Aswin Murugan wrote:
> The Qualcomm PCIe DT binding moved the PHY and PERST# definitions
> from the controller node to the Root Port child node, renaming
> perst-gpios to reset-gpios.
> 
> Look for phys and reset-gpios in the Root Port node
> (device_type = "pci") and fall back to the legacy controller-node
> properties when they are not present.
> 
> [...]

Thanks, Applied to https://source.denx.de/u-boot/custodians/u-boot-ufs (u-boot-pci-next)

[1/1] PCI: qcom: support PHY and reset GPIO in Root Port node
      https://source.denx.de/u-boot/custodians/u-boot-ufs/-/commit/82e2825421022871b0315d302452f44da63e1159

-- 
Neil

