Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFAFA606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 10:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=syyj4eBu;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=VadfNXdm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5C444809B1;
	Tue, 29 Dec 2026 10:43:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1yviPgrAORWv; Tue, 29 Dec 2026 10:43:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A1A3380698
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798541002;
	b=Nua7zKp30OwP5UnmFnFJVMVyAJtYAMPeUYKmLM7VfOxLwhz2rl3OCya03AMOD6ci04OC
	 KkN/cTLymk9vfiYW1k/GAqQkgad4q5DW1+dd+fSNUdd/x1fIx9JK4ms4ZJeRsTknarGLb
	 RkJc786VXoqHOEqIDxIaiF7WN5Tds2+XYVWHhG0DCvVT42kb7CcbpEZZsIerXMDcIP53M
	 RR1oTTvxG3e5l48oB4SU9Yf1sXYCkqAPWYBTdh19cGkPsH/rUk/iWoFcqUyO4IRoP14+g
	 kTOldMSpXXZYkh8i49SwfQJ9zmT9/OSNRbyDFY7RZ8aFo9BFyIUr0eAVrjIWL/mZ2bQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798541002;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:References:
	 In-Reply-To:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=pH26tFg2Z9YUpAaIP8x9iHCtVL6nADoun4LxlGgcXH0=;
	b=OeXhy0cGh6PqU1ZsCDhZt2bw3bTlC5KTKExKVkYC80dK0zooVI6xxlO3mt6yspps9OwP
	 avx0/FaXThvneFphCQbD2eUgpESByw4dfPSokFXTEHNbQJWbFNbUGnUgOce2ayqiYDWrh
	 S2PmFWI5HD/6bbch10xrh3EGkQe3eXb+M3uG8yS7t6225dn/rHQflqPwjZ5Xmq0Y4oram
	 jyAfgDOKYLsRE/2v0XTYLsLn+9ooKA4wZYz8jn3GjprJ7vbsfIOMSlVp9eWSGM1wBndzO
	 xPdKmh56nN4HCFTlEmC/kGRiztBfDluToo+FBiJAc92jMgQUXGRogsW5KeSWMitW9pA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798541002;
	bh=pH26tFg2Z9YUpAaIP8x9iHCtVL6nADoun4LxlGgcXH0=;
	h=Date:To:Cc:Subject:From:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=syyj4eBujAcInGUKvP/VMOQ611MhwAnQ+A6FGHZGcAIPFphIHEpywTLNMsFbwaarU
	 4H9nG8O3oKSodu0JjgY2cw3vXyizdB9YDP0LtvkDhW7jPxiOSoTFYmZn4xmtjYfPe7
	 yLq84ARHjShkb6osIQDgwW3N023AUN1gp09D/Ty3vrlu2c0Ee3FjLAHy6RkHfM8Xup
	 x0R9iBeC9WySC1X0m9SlhbOes+o8QDZu3Vre7c9qKtrCNgfsvO7OpJtl/MetvpKbPD
	 mxQLnB8JfHbktmDQa0xskCVzUMSWX2GF1F40/ySgpDcK9qzTZl9vrH4ccpXTh3ONen
	 ojeeAFCsuHyDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A1A3380698;
	Tue, 29 Dec 2026 10:43:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5546949E
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 10:43:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3ADD740087
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 10:43:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PcIStl-DlrVS for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 10:43:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 47AAC4006F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=170.10.71.151
X-Greylist: delayed 632 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 29 Dec 2026 10:43:20 UTC
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=vominov.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256
 header.s=s1447476 header.b=VadfNXdm
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.71.151;
 helo=a5i151.smtp2go.com;
 envelope-from=bounce.6pid5vvkvq2gly7=vpz6822esqdq=2pwhmwlrjoi2h5@em1447476.vominov.com;
 receiver=<UNKNOWN> 
Received: from a5i151.smtp2go.com (a5i151.smtp2go.com [170.10.71.151])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 47AAC4006F
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 10:43:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vominov.com;
 i=@vominov.com; q=dns/txt; s=s1447476; t=1798540389; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=pH26tFg2Z9YUpAaIP8x9iHCtVL6nADoun4LxlGgcXH0=;
 b=VadfNXdmFUAMB5nUnX3V2mNaTLl5CBGgIx5TTwfgXVNW9ZD6p/1nyqNpHBKrdfR+qmWS0
 ESGW9VRLRu1s02u/kovrXpQ7Ub3x+djseP8rxdOj+C9cspHQ9YmSszEK9aOE8djSGgxOBbd
 YVJqBFJUvOz5TKky1GvIXFIiISi4IR5bYBEKPcSAPKfoBZfmcAxW8K28uqfubN9Cfl1o2H3
 FYb/27kYEw4r3eT4zlfRU9h3Q7d+VH2vkJ0eckaXdq90d84srW+269rTn/5cJY7pv9DjPb6
 ALc1My+u1hUmcQU//J0TOfrZH57OslMyttxpPKJ6xxXeKWuOKLTioKhGgjRg==
Received: from [10.145.253.50] (helo=localhost) by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
 (Exim 4.100.3) (envelope-from <anshul@vominov.com>)
 id 1xiUVW-AIkwcC8mjZE-5EO9; Tue, 29 Dec 2026 10:32:42 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 16:02:37 +0530
Message-Id: <DNX5CHUUQPK6.1OKX13CV35COV@vominov.com>
To: "Aksh Garg" <a-garg7@ti.com>, "Anshul Dalal" <anshul@vominov.com>,
 <u-boot@lists.u-boot-project.org>
Cc: "Tom Rini" <trini@konsulko.com>
Subject: Re: [PATCH] spl: spl_ram: avoid repeated calls to spl_boot_device
From: "Anshul Dalal" <anshul@vominov.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261229-minor_fix_spl_boot_device-v1-1-df32813f51a2@vominov.com>
 <5322e380-cdcf-40b4-8379-e76ccfe835d3@ti.com>
In-Reply-To: <5322e380-cdcf-40b4-8379-e76ccfe835d3@ti.com>
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 1447476m:1447476aU70_kv:1447476sUoTohrB-G
X-smtpcorp-track: tL1977pjLATu.P8f3tmAnPU6u.65lDJw8QHcn
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FROM_FMBLA_NEWDOM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 29, 2026 at 3:56 PM IST, Aksh Garg wrote:
> On 29/12/26 15:27, Anshul Dalal wrote:
>> The boot device already gets stored in bootdev as part of spl_load.
>> Therefore we should just reuse the value instead of calling
>> spl_boot_device multiple times.
>>=20
>> Signed-off-by: Anshul Dalal <anshul@vominov.com>
>> ---
>> There's another similar reference in spl_ram_load_read which I couldn't
>> easily get rid of. Let me know if anybody has any ideas.
>>=20
>> Aksh, feel free to incoprorate this as part of your v2 if you're
>> refactoring the same area.
>
> Hi Anshul,
>
> I will be removing this complete ifdef instance as a part of v2 series
> of DFU over PCI.
>
> Regards,
> Aksh Garg

Sounds good, this patch can be dropped then. Thanks!
