Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BABC606A31F
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 22:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lc66lyl6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4jmFiS0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 848D26064A;
	Sat,  5 Dec 2026 22:06:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SNT_c3809ncF; Sat,  5 Dec 2026 22:06:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CD0C160627
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796508411;
	b=C9cnJR6sz3XMbhDUsKVHXs7/+k32n5SRrHcTZOz9SYYqWSg9vFuBKmScnpSNVe7kuse8
	 Rgki/wuoR9HS/jycEyTdOmXJqGDvGKCkMw5zr1PE/gFSVbwmjq8Y6O/VxTHpIFLUV2R2y
	 FvltoL+OcLHUSchnvuu3oqocIKx9506n0QlVLm4iKHdPyOFZUf5ymdpUDUAGmeApmn9HH
	 NOBo1CThJy5HZUZ92UYCmh0HzVLwwTCT+pFr17tXOCaAUElg0yNKO5Gl0WwPo1DZLCGdh
	 sQSLbXFKd1RW+/I8pkNDAnf9bfDWk9eYTS5GvtZsA5g2SxQG/CQaCtU9aVxMiBZ+t2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796508411;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=b8KHBzc+STjgSJrcpFWtB75UpZDAyyVKWGpVCXvRupc=;
	b=CraUsXNYQrffU2fV6T7RbYcwcDnMilGtCPfsuxddhZ/ciPAIpmTla3HOSM8Eg8XHsioW
	 j2n9PPv/OSf/XgvNj6bx9OUxNB+2Oj1M/Yckc2OE+QH3a4YsPbhj10XEncc0M3w6N+B0i
	 ShRun6w80OxddEBGuAjzkM8g0wG6JYWPsZjtxmu39Wakd5GIDHrZpnpmkV0s2fzGBNi2a
	 vFpDhxikUeTrTYQdJUSgrK809OaEczR+fAZsc61NkSLeHY1IDfY8f7vFOAPDItITS4KMY
	 fuIVDsWuqnkSSOb2qoHZCTcV1183oINiwBDjbqo6mL31hteyBzzYHsN0P7WOJlEiwlw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796508411;
	bh=b8KHBzc+STjgSJrcpFWtB75UpZDAyyVKWGpVCXvRupc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lc66lyl6LjO/aGfDmQiA8NWFt5xv1yjdokUaHkqJhXAGxXboumHAIf+pc3tiMGNVL
	 Ggx4Mbcocn0C1xsZXjkArC+hgpZhFeR3SOuDQvVpESZAt6OjKZAT8VGh8kYPImAuRf
	 zEs9gC+JykkNloA2lbQX+0rY0Q8ilG7IQXS1nwwJiWLOg8HEZvmB66x0EHyOOsUHgH
	 JyywJSwgYrM04ybcEkLlp4yIz0XUYgtGIIbCYPPCXuX/ikpiP2ernYJkYSFkBKzmL3
	 XoCjghtOfunZdilzWMZ6doFFDQ3LM1RCLBe9PWWVaMNqAlewBeefsHFvQE3coS00t2
	 vJr0TrNuRJqKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CD0C160627;
	Sat,  5 Dec 2026 22:06:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C9B77158
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:06:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C733A406AC
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:06:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gbCYNsSkMSBb for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 22:06:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 985D340629
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::132"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::132; helo=mail-lf1-x132.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=X4jmFiS0
Received: from mail-lf1-x132.google.com (mail-lf1-x132.google.com
 [IPv6:2a00:1450:4864:20::132])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 985D340629
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:06:47 +0000 (UTC)
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-5c1a3374400so1560104e87.2
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 14:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796508405; x=1797113205;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=b8KHBzc+STjgSJrcpFWtB75UpZDAyyVKWGpVCXvRupc=;
 b=X4jmFiS0ekq8eiesuAKHGvjG9IGZsaPGgVq8QQkhCcbomUZCnKRrmXmSo9z2DUn15+
 MfkO203uWSfXPj4nebj6Me0WjkoSncEgl0m8TSayryac53O0eNFef/yZY8Lhri66pEeQ
 SpR0UiWbiGjEWnhi00gLLztgRoTOyPnA67ioeyPfMK7ayJPKL5ZJSsQ+JiBfwSjDIuus
 +jYB4xbozkq2Pij+mVtyx9F9uaXDdrJxyRnnmEWe8QQVFZyKgiu9GjN3iyuPhfYQufMs
 B8wouz7AtMi2ehenQjwSdH+Auvk9/p22HevawUlrmiWNa+0bb9Wo6e+oQCTF+fFqp3HV
 4eTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796508405; x=1797113205;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=b8KHBzc+STjgSJrcpFWtB75UpZDAyyVKWGpVCXvRupc=;
 b=KTf0oi0qTpbjbqsojfVHULnB0sD+b29jXepoccI7yInkRVsd7paeaVDWhRuD0otx+0
 oyrrkL8DiAZ7XEiVhfBB3oeQKOvDtAISjEvloNhq5o0ozpCQKzx/TQ9z+VCGFJG9Y7u+
 g7G/by8GhYpT4mRSFSbBTC6fx47xJJT/+S638Zz4futEH4zcI2IbqEljhqO8PoXqaaZx
 rFaon/5S8QJkXP1GFx3M/qSJuky8pc+rL7ktkkU3z4p/HdeYH3FEPSPBM6HkJI3oKybS
 wRGVQOR4EWZ9xdkYgTnBXsUFx7OCCsKwTcjaEQa0/NXFW6eUUgX082581cyPBxkEWQQu
 dWcg==
X-Forwarded-Encrypted: i=1;
 AL+hErFL/DFBVKfgXorbLgzYvVYj0Sel+/uNKxW6oc65U+rPUoQjz3leqke5YF4OmNU4J7rJyoUmlqs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uE5ZF6F7fg6Vf5vcpkH7UyZZRduNb0pxlfO5gSKO6vDTyCIjWDb
 rVAbkRzTaWsm92BVfaAXstJ2YGsIxpfL4IWbwdskHBd8nsNyddnyBpU7Clwsn1lJIkD+nurq5tk
 /QXWlDCxLBo67gS9vL/inPWMUrLJMIk+ffQ==
X-Gm-Gg: AZFdTZdg1A5/hCyVjvxJtmz0MRBz5OQOZh0iWcPjAdy94pTJ6SGu10vWJIZrh8W2hgq
 AFjMitZ6P7x5k7c9PGvdmSJZF2BYi2R2Yz2AaxrVclbmbQlpSGc9Mm/zAyn92IDgWAuewc2j8mg
 GajnDKynwEVdZeh6k1DUCEjCi5dbhRBdTxilz5wJ8zjPcNBLgRpnsJe4I5oGd3nTl3S91Su2YqF
 0DmuUQFXY9eB1nII55tcM5FopG55N5s0z8k+dzxcZIk2mW+zIUlMs4LmQ24EdWqJlGnFub179yt
 FEMKh997bcm4a1wSTcGFtM91RAHcPznQdtxjT9vXqwSzivD3glJMNBwNe4jmLZNZEHJsO3UULsd
 GC83KsiZYMpAWHmQlR4Lx2g2VIqINIgZHkfQROch5wxyHKCdKLvoK5X4PXj+e1P2Cgz4xQPwfFs
 SD2gYPqut04IQc+XH4RjPh1f+wbw==
X-Received: by 2002:a05:6512:2284:b0:5c3:97ad:e9c7 with SMTP id
 2adb3069b0e04-5c397adeb35mr88077e87.37.1796508405049; Sat, 05 Dec 2026
 14:06:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1794391398.git.nora.schiffer@ew.tq-group.com>
 <be14ca0607d52bd18d3c2c217acfef12e00480de.1794391398.git.nora.schiffer@ew.tq-group.com>
In-Reply-To: <be14ca0607d52bd18d3c2c217acfef12e00480de.1794391398.git.nora.schiffer@ew.tq-group.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Sat, 5 Dec 2026 19:06:33 -0300
X-Gm-Features: Aa3M54pv2ic0AOB_cpEoX5_xVyBLBlnOYlqy0W3xTbnL5wZx0yaO43O18Dqvf4I
Message-ID: <CAOMZO5CixLepkhNc449=FEeyVGfhgjMLZ_KyPRhxLqwgzw819g@mail.gmail.com>
Subject: Re: [PATCH v2 1/7] regulator: anatop: fix probe without vin-supply
To: Nora Schiffer <nora.schiffer@ew.tq-group.com>
Cc: Stefano Babic <sbabic@nabladev.com>, Marek Vasut <marex@nabladev.com>,
 Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, u-boot@ew.tq-group.com,
 u-boot@lists.u-boot-project.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 11, 2026 at 7:13=E2=80=AFAM Nora Schiffer
<nora.schiffer@ew.tq-group.com> wrote:
>
> device_get_supply_regulator() returns -ENOENT, not -ENODEV when no
> supply exists. This fixes the probe on i.MX7D.
>
> Signed-off-by: Nora Schiffer <nora.schiffer@ew.tq-group.com>

Reviewed-by: Fabio Estevam <festevam@gmail.com>
