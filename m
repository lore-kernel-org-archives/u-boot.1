Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC0BC606A333
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 08:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TwcQSX61;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=opqf+R5v
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B25F3859F1;
	Fri,  4 Dec 2026 08:58:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ygXhGaOMqSEi; Fri,  4 Dec 2026 08:58:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2E909846F1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796374714;
	b=QLebgVdTfgPQoXV4oSMo5URxK+bQQvKENXWvmZQm4RtB09z6/BIn7I78453/PSdB3/4S
	 37wxaJJq7mYNpB/HoS54tSboGxe0V/MqMrDG3Oe1wCztqyCJLl9a27WQlKrDvFAL6Y0Eb
	 fSstRwCZsUkZ9s4xqGLNQgKCYOse9M+BtLGurruvBIsIYRf6rNYsCB73tJ7+513UR0f5q
	 QBEMnZ6qKLJ8mNX39+r+ZP1m4ArT8F7/5Kv7botZOJhFfb0UUW8Z2XA65P6ri+xwBQ/gT
	 JZMZPWUp1kvU719zAB6UBJaJcqmCRa7mSFSktC21BXOVORFGOw+lIbkgMkfPTNuMZGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796374714;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To:X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=own3nexKiAYllPhCMZGbUmEqb/D5e9axKALllgUKJyE=;
	b=qE0LAMUjk9kLS1mfqMMEbgvux/aVTlPHppZkKzvQf2CPC7nk5hdERQ3mA4OASnYP80Wt
	 692xYiON6rBOulG+0PuAsDEhPtGYk3FkQyiGcycI/0KathCpw8yPn/+kUiYvCHO0bqDqN
	 ZzTMCUMe/KP3CnQY7035zrbYVwTITkFiXXCauQCSZ1Y60ccNW+iG0MufTszAMxYEiKgDD
	 QpbZ6TzP4FsCeUR9uNouoC0xZa/OBIhawp9ejIHVz9nbBPVo0C510qV2Jr2IZAKjdI8NQ
	 zoETYWFuiQsdY6VVRDxTRmu0JFBrMz0tptWI3RX1CPQRlqk1SN6qr9y+dQ17rFDf0TA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796374714;
	bh=own3nexKiAYllPhCMZGbUmEqb/D5e9axKALllgUKJyE=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TwcQSX61C9C9kG0GPUOTnbhLgrNzL4I/B9Vl/Z5yVa1BEJNgBazYzVt967LXuPiDi
	 aPLlXKgMxrFqvEtGAuDoIPQ1FxJyUfr+R4FPSSKUTNVf7QvrvLOiKr6M+Cnx53b6QQ
	 zVLtdbXJ3kCn0b78MyaR27jtnBLw1GhJju3VE0dOV0yxafLBigK5Xq3y26Nu6xe0uO
	 +nz+5Zm7suhDLLWwWzKLOI8j0CQoHnWueGHpJQXCqJ9QgdmuFmJN2goT/ibaAWwytg
	 c/cMnrQYThiqd03JJFh8eUL5+xTuG/jixUwhbOOzOm5QQ42ZijZL5tLFMDEjmRel8e
	 jad+uCGyF2+yQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2E909846F1;
	Fri,  4 Dec 2026 08:58:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id ECCD02A8
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 08:58:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D3A8540DDA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 08:58:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4g6qn8JyQ8MT for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 08:58:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CB29140ADD
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=opqf+R5v
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CB29140ADD
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 08:58:29 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=opqf+R5vLiWgXnFFEPZ6ywkpENvnf5YyUxNJn9BhXoZbWB4aGI61gq1LlStauM60l0wUzaF16A5UTIb+bb8ToJ9/8pP2WjbOsll1IFHYVz+Yjw/PTpAzR/iRpL3Of0Fa970Z9kpNBYbQMiQNcJMf+NunetCX4j2LaiJbLD/yHaY=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=own3nexKiAYllPhCMZGbUmEqb/D5e9axKALllgUKJyE=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179637467530291.62382001958838;
 Fri, 4 Dec 2026 00:57:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 16:57:48 +0800
Message-Id: <DNBTO9Z9IOXF.2B4A8Y2GU38IW@pigmoral.tech>
Cc: <u-boot@lists.u-boot-project.org>, "Yao Zi" <me@ziyao.cc>, "Hung-Chun
 Tseng" <alan.tseng.cs@gmail.com>, <u-boot-spacemit@groups.io>, "Tom Rini"
 <trini@konsulko.com>, "Yixun Lan" <dlan@kernel.org>, "Udit Kumar"
 <u-kumar1@ti.com>, "Bin Liu" <b-liu@ti.com>, "Tim Ouyang"
 <tim609@andestech.com>, "Leo Liang" <leo.liang@sifive.com>, "E Shattow"
 <e@freeshell.de>, "Eric Chung" <eric.chung@riscstar.com>
Subject: Re: [PATCH v2 2/5] riscv: spacemit: k3: Add SPL initialization support
From: "Junhui Liu" <junhui.liu@pigmoral.tech>
To: "Guillaume La Roque" <glaroque@baylibre.com>, "Junhui Liu"
 <junhui.liu@pigmoral.tech>
X-Mailer: aerc 0.22.0
References: <20261203-k3-ddr-v2-0-44ee34164537@pigmoral.tech>
 <20261203-k3-ddr-v2-2-44ee34164537@pigmoral.tech>
 <179632113397.1655575.325906576681536214.b4-review@b4>
In-Reply-To: <179632113397.1655575.325906576681536214.b4-review@b4>
X-ZohoMailClient: External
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Guillaume,

On Fri Dec 4, 2026 at 2:05 AM CST, Guillaume La Roque wrote:
> On Thu, 03 Dec 2026 14:26:31 +0800, Junhui Liu <junhui.liu@pigmoral.tech>=
 wrote:
>
> Hi Junhui,
>
>>
>> diff --git a/board/spacemit/k3/spl.c b/board/spacemit/k3/spl.c
>> new file mode 100644
>> index 000000000000..390ec9e73d77
>> --- /dev/null
>> +++ b/board/spacemit/k3/spl.c
>> @@ -0,0 +1,97 @@
>> [ ... skip 75 lines ... ]
>> +{
>> +	int ret;
>> +
>> +	ret =3D setup_ddr_plat();
>> +	if (ret) {
>> +		printf("DDR identification failed: %d\n", ret);
>
> The cover letter changelog and the commit message of 1/5 say the
> driver falls back to MT62F1G32D2DS when the part number is missing or
> unsupported, but the code only does it for an unsupported one. When
> the EEPROM has no part number entry, read_ddr_part_number() returns
> -ENOENT, spl_board_init_f() returns the error here and SPL panics
> before the driver is probed. Either this error path or the description
> should be updated.

Thanks for catching this.

I added the MT62F1G32D2DS fallback in k3_ddr_find_profile() in patch 1,
but forgot to update the EEPROM error path here.

I'll fix this in the next version.

>
> Thanks,
> Guillaume

--=20
Best regards,
Junhui Liu

