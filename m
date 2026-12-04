Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA36606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 14:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=f5ul/Bbg;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ODkkmNPB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 66D4540EA0;
	Fri,  4 Dec 2026 14:31:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AqmYN37WP-9p; Fri,  4 Dec 2026 14:31:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C0A0640EBC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796394705;
	b=Rewvth2xU5uATLe9YeGbnTJr+1n0lhmgomoMfybMG5xQO+KOw2/Eaq4kgD/CkdQ526A3
	 T0kblwpYoQagMuUJjyUKNwVZJNx3FVS0wb0F8m7FWFgjvxR9UmgqZrJQG9uSTq257EHZJ
	 bfJQW7Khw/8YqcMoyqXCGe1qpX7zSCekoLyDd5W5VvEE7dyAOOKNF9YVZAKGz8mmYE0Qb
	 VYk7EL88YtL4i8N9ixnv5cJdoqwAVrvpIzBuKr5qIytxBOmkaYJEaM6OuQl6w5plTIskH
	 sbDbTnn/RXncVTfhm9SS3aBsGyUhm0l4Yrc+GH5UOpRjjSLZDXc8eEXZBS21LiF4R3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796394705;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=aQGEV63gUkkdhxxdAcBaFGWLzYj3jw9Zz5JdgUkzOXg=;
	b=Zcdpx9oBr7CcWndPe6gWMRI875hmgF6kDzbRapFDgWy06XrIrQpP2SRSESF17dlVTB9L
	 LNSzHIaVA9l2N7vD2qcShlFe1RZv/dA00q8Q/u1Wp9h+Bduvxano+mfzZG3RZP/rCP7hC
	 ceFXcisjMxB1mndRiLjQUA4Qq8FpC+C+ZlqnIZ8M9MqYvMsxsSNS2IxOXJghJbg8Whv+t
	 ehNpxbm1S0eDMzCESsodee+2pZWTAwEl0UupyEqef89QdjblAERGwsYBbKVDLTV2NLPiD
	 +myvN+JGLUCLk/RP3M/eH1K+W82XUGn3rItv+cZeckq/u1aZm1cuSQUvd20A+yT7FvA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796394704;
	bh=aQGEV63gUkkdhxxdAcBaFGWLzYj3jw9Zz5JdgUkzOXg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=f5ul/BbgV98rBNgF9XUxQmFGK+LfpNDAPaSmIMB85bPTvm7TMk8FEm9hHS+guGiWm
	 efj5x67b+9vxugbvciYRJfRI8K/buz1m8usoT424sPryg/Tijrp1+rfXcyibg2NYsi
	 ofOBGhKFwxiVLjohX3XIPE33anlc8yHOxve18PfZ11J0h9MHnPSbg1Bh7JxnP2S6g9
	 xKJs+3338EyIP7DGSg4X6i3xl/p8kX325GmubFFEjZSpXWm5suhd1Z89NtH2vhnfsy
	 YbGaKUSHxjlV/AFF3UlBSqsDRj6Fs8AXgwKzjMGSlvUKrm6GPZ561mcrzOkqE1wLGw
	 SzM7xACfGm/Vw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C0A0640EBC;
	Fri,  4 Dec 2026 14:31:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D753CE0
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C93CA846AC
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1wPdkOJvo1Eq for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 14:31:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F0A3D85F40
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=ODkkmNPB
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F0A3D85F40
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:33 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so635836f8f.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 06:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796394692; x=1796999492;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=aQGEV63gUkkdhxxdAcBaFGWLzYj3jw9Zz5JdgUkzOXg=;
 b=ODkkmNPBmjkhe0MBVcSWcEWtXIk0aeiKFbYbFNO0Eiuf0c0U74tXolGrKqVJ7B9ozJ
 HJYp4RK4f06CPqCtCFA1ZtsmMatgyF4Nu16B0pXRsaAbPs2rgWeBJWnbypYSrBYQ84RX
 WW/hhDFxA4wP8N2Zgo/5Znz6s74Tw2SM3EzX/xa21cWX14CMi3IhlGm4j7GBZa+Jl+au
 OXO480nJXiCESnQ6LwtyV8Kl8JqujAs7i1pn2bMmHBjY5SVt0Dy/nqAi2jp9835g5fZy
 OTCaCQw6mrDxxAGVsDRrWW886K+6zWg1uhYnAyphhiZ2qDqaqtT0p+IELalrxbzdrlyv
 o69g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796394692; x=1796999492;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aQGEV63gUkkdhxxdAcBaFGWLzYj3jw9Zz5JdgUkzOXg=;
 b=ASusXa6ucTeuIy894wfXL0BUeu9cHQOrNNjaNKTjtScOJpe3xML1afgCWncDAE3VU/
 G6enXbk15r6jLkcCkb3SAzWJ+pno5WpIWeNefhRiCkt/I8Q9qEK2XLr/3SYVDYP7ElIW
 9was3DgwynLe6qr1XPM5bkJWBdF/ZC/HrC+2Q0JyvFPk2ouxGX0IlJQgo1pYchIW0DBx
 Soc4g1bu/zX7H0FRAgHdt3o3M7uMtCCiU0ZN4aotz5LLP6HWJbzORqhehddQRKUsF5N2
 LUt5p5z9SqmM5u1v1QRfPn/twGCtoQrF6oQ7X7at8bD6mswjruzMcWgzatXI1e2B5ijG
 1GZg==
X-Forwarded-Encrypted: i=1;
 AL+hErGW3Vjs+QDATz+E/zqJlNyu0Howbe/Xpx4+z1PV8EdMxFj9kfWRqezSMn78GW8CgkBIUTpRKro=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEDFE8hcma1VzZuqhB7jv2ZgOA2yAPLwh9JD7Fnki7Rj1sdVYaE
 ZN0eLqy7j0UIftXlBhZtQa+B9YxMmxlfFp64bW5uXkd3+697gYiDo+dnQfoBGouEUZ0=
X-Gm-Gg: AZFdTZeu0ZvVvwK6RBx3Zcfp5Q+lDxCu4jmZ2THAItjJMv03nh/mK+d5lAB3np0XpmX
 iBIdpfmHOebOmjaSi08Cq5Wgz63a0OH7D9WRB4X+SXsK65Gsm95ZzkleXOQ/7I0q1E2vR050kbw
 6fSysDrU5B+L762WhlknKn3Kf57NTDAUKteA/GJBA+GgEt6EMd3yIdplAYWgKbTmkKw1ZPzQQYP
 25pDT0onLk7dkwfIBI+NAROlp3FfXplCQT5l6doL3OCUlgtfDNXW78drhw7zYh00yJz+TVKVuQd
 vf5NNI4GCW2C6qA+qT/NPT87biPoRmB6DXXBeE6llLsMrULb9fmgHkBtoNruGZ82EsxRSU6O8/7
 XvyDhcu+ufd5XiHH7WeQbD6OrDz6gFLMEhaSa5MWy6Izlba859J23bhg2FEWivqGR5Fs5ERXNbN
 VcXr7CT+3cUvOdmD0c+DtYeF3Qgd+gpIMIVHxp3cMptJ/UU6CFxLCmsRctc6fGZbkLTjpX+xjwV
 C5BDI+fAZGOUjUiebOK7pQJ8VSYD6vG9wq9biHiXGmHIp1edbh0oNx/mI7Cm1/KfYu+MgcC1Rh0
 kmoyk6AtgeAvov+mVLR6B+lOr9mnAbtK4cINMYcnv+aCrCg6AKs=
X-Received: by 2002:a05:6000:455c:b0:4ac:f79a:28ab with SMTP id
 ffacd0b85a97d-4d1e2b0791dmr3611945f8f.8.1796394691616; 
 Fri, 04 Dec 2026 06:31:31 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad3a5sm7037333f8f.9.2026.12.04.06.31.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:31:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 08/11] net: lwip: let UDP senders avoid neighbor queues
From: Guillaume La Roque <glaroque@baylibre.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org, Guillaume La Roque <glaroque@baylibre.com>, 
 Tom Rini <trini@konsulko.com>, Quentin Schulz <quentin.schulz@cherry.de>, 
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>, 
 Kuan-Wei Chiu <visitorckw@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Mingtian Li <limingtian@email.szu.edu.cn>, 
 Mateusz Furdyna <mateusz.furdyna@nokia.com>, 
 Casey Connolly <casey.connolly@linaro.org>, Sam Day <me@samcday.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>, 
 Julien Masson <jmasson@baylibre.com>
In-Reply-To: <20261201-submit-lwip-fastboot-v1-v3-8-bcde28f6d2f2@gmail.com>
References: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
 <20261201-submit-lwip-fastboot-v1-v3-8-bcde28f6d2f2@gmail.com>
Date: Fri, 04 Dec 2026 15:31:18 +0100
Message-Id: <179639467891.4144025.16306833356044103056.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796394680; l=630;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=L4o19WAGA97W+VfFHpzAmrhofZqrrmfkAgMGrJHBxQE=;
 b=LHq3MN2xjIBQCkbvYBFSwwpuiUxjrhXJY+o6fQPqQVE/i/na+TnCBV4Jm3SNSaQvHOC1xOn3k
 qPFOVoaaOrgBbyAdLHNzqv5ZmXYkhCnxyQDaNfQX9eV/d11qwVHRm8H
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 14:32:49 -0700, James Hilliard <james.hilliard1@gmail.com> wrote:
> A UDP sender can stop its network interface after send reports
> success, even when lwIP has only queued the packet for ARP or IPv6
> neighbor discovery. The queued packet is then lost before reaching the
> link.
> 
> Add a pbuf flag to return ERR_WOULDBLOCK instead of retaining
> such packets. Carry it to a separately allocated UDP header pbuf;
> leave normal neighbor queueing unchanged for other traffic.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
