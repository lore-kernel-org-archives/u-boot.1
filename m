Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D504606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 22:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=q/LhZc5P;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=iKH/YO0W
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 48760608F9;
	Fri,  4 Dec 2026 22:19:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0ie_aNjDoeDT; Fri,  4 Dec 2026 22:19:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9B69A608B8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796422762;
	b=f5MxAP3qehZoekvPmcRVTnEH2VdsueJHVKZFDq3aYK+8ADqyFP0kqxOV904+d8wz05S5
	 3ZsK2owBN59MYsyHdbWmBz8SYZOewqUKs1Wv1w7+kgowdkLaAf3ZGDJ1o3ONDbONqKf4D
	 lI+91BrHml1E76csEcp1CXHMYYlw6UQB+3Y+4/IijkxSpof1OTxb45x+lEVqOsV8eyTV2
	 LqfllREhPylEtC1g+EVVT1sWZjHi5aIyN88En9BLbDPgyBiKhUJagcUWmykuCcvuTTzs2
	 7AAnY3tHUm4k5TFNqoT+LjGEsPUTcbzDdTNle2RADsIedaTmZXbO8MusAsIR/yGAtqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422762;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=dhoY3wYqK707sM6GxCkerhM0BIfalwpfoxwvwambdMM=;
	b=r+4FuNyIIqlxK3wmV854bP1s6+taRBzYky1pNuVWEX+0VxZgfHfj+Nhg0klgbGChxjIG
	 nuJ6MVFyuZNIJPASIHcAssiPjcRYqsL0U46p6OAHt5ycz3CjvIz7XBowmap6KbIFg+JZz
	 uKR2jJ6bXE1wLfLSeWq+z3oDs8Ps9mmNz2kbKtuLWn2Gcy3juSlH7dGisLiPrDbIFzHby
	 Ao4iIs/5Q/uNzZH8QJcrTC41E0xeF8CM+RMSU9RRfLcJQ6SiIPnTVRiH9WmP+ggIK46/B
	 qJopbw/3Fsl+bYo2N6oGT7/jcdPdOdWn0jcOkp2HC3ZDhGtCrWzPahpyxVaoJKU8KQg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796422762;
	bh=dhoY3wYqK707sM6GxCkerhM0BIfalwpfoxwvwambdMM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=q/LhZc5PcxEtKhsa90F9F3Qpt37Wkem4UAAo/smKiTKGcZrpzalSdWx4UqUP42o3/
	 yhVkr6BdUeB7rgJUr8aultjsms4qU52ucFtx8z50pzKByjhU4d9He6JEsX1pBxQ9qE
	 l2LonS5G4Jv81/slWQTWQo0fkRS0R9+AwJwPbsamt1ayXuppgRlfca6nTfesszJ0WI
	 I3bU4oPZCE40yXeinUnESk2LjY+4ERPa6HKiVnmdnVfwSltyGsgzNKzu+X1LYSnJYS
	 OGUCwcU6juAN0/aDAmqauhapu7xhY9N1LR1eES9g8eSTg1tIEqOgZ+eq+AqEy+OaMl
	 hf/6NvrpSlr2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9B69A608B8;
	Fri,  4 Dec 2026 22:19:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id AA736A0E
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9C3B040DD9
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7ySNqd_HZkoD for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 22:19:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CFDD440DA5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2b; helo=mail-oa1-x2b.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=iKH/YO0W
Received: from mail-oa1-x2b.google.com (mail-oa1-x2b.google.com
 [IPv6:2001:4860:4864:20::2b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CFDD440DA5
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:18 +0000 (UTC)
Received: by mail-oa1-x2b.google.com with SMTP id
 586e51a60fabf-48ed188ee81so765799fac.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 14:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796422757; x=1797027557;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dhoY3wYqK707sM6GxCkerhM0BIfalwpfoxwvwambdMM=;
 b=iKH/YO0WF5VBZfyTYQScJJVzFWUm0NIz+DfagCToGMziWYegqNiHEIJCr8ilEfT1hs
 QlkdbRSKRHk2uwqLHYjfc3BEaMN5g9yeZ7H+40ZQ+Z/t/xy6OGevKQua9eRkpAevL6vD
 ZIIp5O4sdY3alKJdk8uJowLEjp5M9E6ptFhtE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796422757; x=1797027557;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dhoY3wYqK707sM6GxCkerhM0BIfalwpfoxwvwambdMM=;
 b=JfDZdj9GkbTvUyxq8AuFBs2jsBrrlqjRZWY4zR8SE1zUTAopl5iAM6mVRWeYSpQQRp
 3DXcMgynkg/JI3JWZyk2ZfUkCLwoySbYPN4JIQlDz6ItZlTH0Jx92y3JAeMIu2u46IFw
 dzLXKoZN5UC+d3yeKIUW3tikBzSS3OGe04AaDtkiX77g8grKdmFKimK0CeLKkqZxxVSV
 rhoY3G/jZXP1i12vZaJojIJoRlJoQDh1fdgDcgJ+wfz/C5Y5i1G7MjcAMTL/Dpx0Tknv
 F2nGzSazkZOcrqSpIZcTP6VSTh5YnakOn5Pr1AvAc1bT1Z+xklgWeAB6B9giOn8eo+3m
 f45g==
X-Gm-Message-State: AB4q+uHtWkp6vxBljvS3gKaN37Edqbyl7uYpYJvDW1YixuMdNx+zNQ/9
 FlaQE1cUSGeTHrJf7BherF49xUMmcwMBrEDJL9jJmSx1SFFP9+FUrMUnFZekFBeyoeQ=
X-Gm-Gg: AZFdTZepbJeU9Dw3DskCehk9HTvK+FfMTFy5zxZSATHp2DspCB4ZUzZsQfBHx0zVIrj
 HMU7qMkZDTAp42jwiK+drXegdFdzRYfwS1KknIgN4ADvEKLqA7JNXY/H3T1WPSK4wBG5tY4gPoI
 Xm13raqNX81qOm6dOy933FHvgacKyDTCnMuYl84VTb4yZWgbcHItSTAZGYBS/8hYlR+ZYAjWqPY
 Rc11nsXKC9eN8rxRrzRzp5H9pn+zhtgb8W/9MKpM/3lo0x0v5+yx/fzHbZTCxCk1WSMiw9O9F4N
 61FDI1Lt4QiilibkgT/+obCOUP9VWtDLQy0mTh0wkW4rb2Zt9/qPBqx58S6yCN/TzTguTzxI2cB
 /bUM06yDc+0DQIkfYjvkAjHztJDukzbW9l8ngujIScliaz0hs6o7XTr02H+Ff9paJpcahV12U+J
 lcJ1I8EmFZYm4nkrPdQapQDdTKkSucPenAtqM5aaB4q1f9VxiIWNOqhi8wQ8wQheP09unY1Z3EN
 JfAcTa7lCjSm9Xfl9kTVX6Rx5blQOXZWAlsec6WNcNXqXXbFAkW6rW3IC1R8Z8aFVMNXM8JXd5X
 9VPmxomZ8eDk1pkn5ZP8FVBwPfxQKGXNkbPZ3WmJNxfcBWH1MbVsOKpLH4MVeQT9PM6gDDE7XtT
 tZlVpkx3Pz3NkWFoVv3nI007iHn1ptARlHsQv9ca6AQGG+omGvI3vjAhxikwXK4YNCxrmt69+MR
 yzb0lxQva4z7U1c2HT7mHths6ZKO3Pel2K5cxOaGb6gH3hJoe371w=
X-Received: by 2002:a05:6870:b2c6:b0:4b7:3fc5:609c with SMTP id
 586e51a60fabf-4e3d5a45021mr3342688fac.31.1796422757518; 
 Fri, 04 Dec 2026 14:19:17 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3c0c702dcsm2344048fac.13.2026.12.04.14.19.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 14:19:16 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 Aspeed BMC SW team <BMC-SW@aspeedtech.com>, 
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, 
 David Lechner <dlechner@baylibre.com>, Eugen Hristev <ehristev@kernel.org>, 
 Fabio Estevam <festevam@gmail.com>, Janne Grunau <j@jannau.net>, 
 Joel Stanley <joel@jms.id.au>, Mark Kettenis <kettenis@openbsd.org>, 
 Matthias Brugger <mbrugger@suse.com>, Michal Simek <michal.simek@amd.com>, 
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Patrick Delaunay <patrick.delaunay@foss.st.com>, 
 Peng Fan <peng.fan@nxp.com>, Peter Robinson <pbrobinson@gmail.com>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, Stefan Bosch <stefan_b@posteo.net>, 
 Stefan Roese <stefan.roese@mailbox.org>, 
 Stefano Babic <sbabic@nabladev.com>, 
 uboot-stm32@st-md-mailman.stormreply.com
In-Reply-To: <20261116174048.3488151-1-marek.vasut+renesas@mailbox.org>
References: <20261116174048.3488151-1-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH] pinctrl: Constify driver ops
Message-Id: <179642275471.2436782.3615640590746444449.b4-ty@konsulko.com>
Date: Fri, 04 Dec 2026 16:19:14 -0600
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 16 Nov 2026 18:40:38 +0100, Marek Vasut wrote:

> Set the ops structure as static const. The structure is not accessible
> from outside of this driver and is not going to be modified at runtime.
> 
> 

Applied to u-boot/next, thanks!

[1/1] pinctrl: Constify driver ops
      commit: a7d095a65e5c87ac21894fece964a9315e1a9909
-- 
Tom


