Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D80DA606A335
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 12:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=daJW3feh;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=A2msKNwG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9DD1A8060C;
	Wed, 30 Dec 2026 12:15:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rhmoh5CQbI52; Wed, 30 Dec 2026 12:15:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EA504808A0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798632948;
	b=j2lGwhlKxQHWj/r2cEEiW+XG11YlLsJr1Ycntjt1vB3YbZhg8xO2vLcbpTdsEtazoUT6
	 Xomawz9SZuaTjVxtytmd2dgAAcXQ1CLvrzVZRHS6/RipDXper6Avex/LSIJQsR1uQVMZ5
	 1UGehxTAocM7dfF7VWC6FKLtGO9r40rS/XWPX+0Vz1OiwSHj1UyOCaqnt4btLBlKNAwgg
	 TTof+LefFEXpfyRjKw1kVK9iqxacKyGk1Q7gL+JLDZgBkfplY5EE2+s53SZmpR//ruioz
	 ooB0NBbw8XREeEQPdiawE2Nzzh9/TBXN8lxFPd3BHt/alHTMFpKh/MWdrq1NoKJHmIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798632948;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CULBgwBefx+hbM9GEhjA1AtcQl2zY/HyizeuKoRsudo=;
	b=B7u/4i2H6X8ykz6CSTxpkFapmWS+ew3lk6l9jYaastZzutJxFqADDQmSNTaQODQPz5yw
	 2+rGex0bbIJCKvHBEuL8VycPzJL+n9U7dHOuFUHnb7M5zvqX23wIC/UwUCjBdAd9ego9a
	 CM4m0S798ZrHqPKV2LTnDug+gu90Ov9jpSmaWnB5acXZ/fURsniam5C8MEg2bF9sZfwv/
	 rxSyNNTqquseu9/NBSzs+HPAIrAJ1ZKa9eFDQJB9osfj1XS8fAG8W2GRNa0CCRfHd2H08
	 gqYyI4FnOXq6/PA0JnHBvbr3DYvs+IDpppASgo/76UREElKZChoDcKNBcUEJKWVOlpg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798632948;
	bh=CULBgwBefx+hbM9GEhjA1AtcQl2zY/HyizeuKoRsudo=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=daJW3fehLu014BYZu5q9U/e1AaM7lqbOm9n5JOnTo40Iyz7KdlciDYv5Yv9VwpCDb
	 4M5B0hEyp3LeAWiZZ99KPB4TxrDRRXxPSxyEXzuYY57b3z49D3ECpSUuXszzM61yAU
	 Wyqj1rVGQMq1s0Ey9HDksZxhCRUBukEnq1N0MWCGMY29oqUaMzWurnMwPDJmLYt5Pp
	 1J1ofK7MTQG+tI+SuOFe8HclGqZyGlag2y7jlHjXjniUTVA4JdWVUYqOtynjNWLe3F
	 MdL4Gt/AG25pTIxpbaU7ncbwpzpNEikmpUIsKKHAEGS/Ltu6FsxqugxRfBX1IzwOnD
	 3SH0o1uSqYzBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EA504808A0;
	Wed, 30 Dec 2026 12:15:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4FC6CD3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 12:15:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 410384015C
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 12:15:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0l9EkcHs7LHm for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 12:15:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 55E65400AF
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=170.10.71.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.71.151;
 helo=a5i151.smtp2go.com;
 envelope-from=bounce.meszwwlposj10a3=4qp6deahgpce=7ftycdoj9nyk15@em1447476.vominov.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=vominov.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256
 header.s=s1447476 header.b=A2msKNwG
Received: from a5i151.smtp2go.com (a5i151.smtp2go.com [170.10.71.151])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 55E65400AF
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 12:15:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vominov.com;
 i=@vominov.com; q=dns/txt; s=s1447476; t=1798632941; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=CULBgwBefx+hbM9GEhjA1AtcQl2zY/HyizeuKoRsudo=;
 b=A2msKNwGoP0kNASQrqXfCvBqRVxiyRrSSSkLxvBTAKz8verEAPzB70thrzhJ38ty3LXCT
 wAEf5kS5aZ3UK07Csg+iyGiNsgdGqjsMekFNFM98vIL+07yH55Zu/gHfW61AZLp/iqJEDqu
 ijkEmzJPdCVWkgwM+9kWQO7C+pVyouvcg7cb27kO5NGw3WaGFrZCwvItznIC37ZGUSIj8g2
 +1OLdnbVY5QoNWGA5m8dfPr+YLg09kEHKnp+9rCaLC60RuiP/VzerUSsrSF7UkIa+Sc56qa
 Oc7bwwNUNus6BWbLJb51kTQ/tz88Bhl2zZeFyiMDaYY5UxLydiTDKi7JrJ8Q==
Received: from [10.145.253.50] (helo=localhost) by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
 (Exim 4.100.3) (envelope-from <anshul@vominov.com>)
 id 1xisab-FnQW0hPwL9a-29E7; Wed, 30 Dec 2026 12:15:34 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 30 Dec 2026 17:45:24 +0530
Message-Id: <DNY25QL4HQT2.3PKAO3XCPVXN@vominov.com>
Cc: "Dario Binacchi" <dario.binacchi@amarulasolutions.com>, "Michael
 Trimarchi" <michael@amarulasolutions.com>, "Tom Rini" <trini@konsulko.com>
Subject: Re: [PATCH] mtd: nand: raw: zynq_nand: Avoid dereferencing
 uninitialized dev
From: "Anshul Dalal" <anshul@vominov.com>
To: "Tamerlan Baziev" <iamtambaru@gmail.com>, "Michal Simek"
 <michal.simek@amd.com>, "Ashok Reddy Soma" <ashok.reddy.soma@amd.com>,
 <u-boot@lists.u-boot-project.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261230-fix-zynq-nand-uninit-dev-v1-1-7afd62322ec1@gmail.com>
In-Reply-To: <20261230-fix-zynq-nand-uninit-dev-v1-1-7afd62322ec1@gmail.com>
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 1447476m:1447476aU70_kv:1447476sGc1onFoST
X-smtpcorp-track: MnzG_uFHHpFL.Yn0JDdo11cXW.XqW6zQncMeZ
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FROM_FMBLA_NEWDOM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 30, 2026 at 4:58 AM IST, Tamerlan Baziev wrote:
> uclass_get_device_by_driver() returns an error without setting *devp
> when uclass_get() or device_probe() fails (it only writes *devp on
> success in uclass_get_device_tail()). Because dev is uninitialized in
> board_nand_init(), dereferencing dev->name when printing the error
> message reads an uninitialized pointer and can crash instead of
> reporting the failure.
>
> Log the driver name directly instead of dereferencing dev->name.
>
> Fixes: 45397a6ea385 ("zynq: mtd: nand: Move zynq nand driver to driver mo=
del")
> Signed-off-by: Tamerlan Baziev <iamtambaru@gmail.com>

Reviewed-by: Anshul Dalal <anshul@vominov.com>

> ---
>  drivers/mtd/nand/raw/zynq_nand.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/mtd/nand/raw/zynq_nand.c b/drivers/mtd/nand/raw/zynq=
_nand.c
> index ca1aff25a52..a00188a3115 100644
> --- a/drivers/mtd/nand/raw/zynq_nand.c
> +++ b/drivers/mtd/nand/raw/zynq_nand.c
> @@ -1297,5 +1297,5 @@ void board_nand_init(void)
>  	ret =3D uclass_get_device_by_driver(UCLASS_MTD,
>  					  DM_DRIVER_GET(zynq_nand), &dev);
>  	if (ret && ret !=3D -ENODEV)
> -		pr_err("Failed to initialize %s. (error %d)\n", dev->name, ret);
> +		pr_err("Failed to initialize zynq_nand. (error %d)\n", ret);
>  }
>
> ---
> base-commit: af98660d5964864feb70e7a7b5d963725e11c1fd
> change-id: 20261230-fix-zynq-nand-uninit-dev-7f875adc5bfc
>
> Best regards,
> -- =20
> Tamerlan Baziev <iamtambaru@gmail.com>


