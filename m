Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E103606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 15:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yJ1gLpdK;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=GVW0FXfr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E50DC410EE;
	Thu, 17 Dec 2026 15:08:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tBdi2MEnhXIv; Thu, 17 Dec 2026 15:08:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D3770410F2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797520129;
	b=VsprmBParFziRrQ65mrQQYV6E/RBuz1pVzrgKymRhyfW/cJLpqkr4KYGwIaGE7Tp423v
	 E266U3l+VipdwLtJhfW5RAX65SozCsxQHia7a39/hz5C+iJjfiBVSyGoDEFj/fs8PppCL
	 atg8gWv7zpQcmeUIhZGPVh0JF7xGoEdauKfvv82MXk4hPmzI4V7ytMezeHLS2s4KttB45
	 o7mHVwPBIpHxt5n8deIeASCbWW0NKBhPJKf+Jux9dUATojdsWYCi7SZmjC8kXQH6Rshol
	 AgwgLL2Wtmw5cote46uRuSL3djd1q3UJTu7foKYcr8ac0Q7lhqOUZvx5N1oJR+uH80g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797520129;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1qMndYyeHVh/nKYBXkteKIc2i4fvZw4cBXODygzwocY=;
	b=YnRMJWvJq+NIzrshbrOBpURKw8hP/JXkIe+qjcGYF3jb3yqj1/kTsEKYP9sRBqz3wNmi
	 WBE0QSa/XImVtmGsKsZmxRb8ejtuHYxAMGkigjRAAOPqrVh6rlf1NtD72SyAorUKdE654
	 25Zz+PzK1+xokrfS623XvbIG+Mm44OpM67qWJewfmQeYMs66ZRmsatR3A9hc9eV6f5O3O
	 hIa+2U5TfZan74AM/6tS/WVql3CcFFI/TnpvCjK8h2et/gji9r/kWutOn5toxtYePwxiV
	 DllZuO8vmtl6nr9xBonlQOEN3vfeFq5ATSUlMHd7JEDay3PUusdTMVrkrWJYgDvdnIQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797520129;
	bh=1qMndYyeHVh/nKYBXkteKIc2i4fvZw4cBXODygzwocY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yJ1gLpdKgutUpTwAUDULQZVYRw9ZHXL42Kkk3uY4Hcn9i2OH+H5gtIWdZXU05uMhm
	 QUv8loPQHZpYSAaPZWN0GXRuv0fV3GRI3SAfn357ApQjLvfeZPNPjasxbVyrdE3/bk
	 NuIPXzg1ahy5nZGUlsvAYij9OyK3G5Dqn7tOJMJvmAQUZjGLV34ocPjqjZ/oNDOm4B
	 xGFzTIuIIxkSBoMwCS4gS2DdQVl/g6w87WDMIN6KP0+DNuxAy2n4Ez3z8syVOkor+G
	 4IU7+M4X3Ob1Pva+SJYc1MEcuDHmwF3Yf5/KuqQqeOngHu+8s4iOvl3nEIY38Bb/TR
	 WN6wx90ISSgGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D3770410F2;
	Thu, 17 Dec 2026 15:08:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 89B4975E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:08:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6FEC040CAD
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:08:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9k9aH0AZpnNl for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 15:08:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5614240149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::6"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::6;
 helo=mail-oo2-x06.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=GVW0FXfr
Received: from mail-oo2-x06.google.com (mail-oo2-x06.google.com
 [IPv6:2607:f8b0:4864:31::6])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5614240149
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:08:44 +0000 (UTC)
Received: by mail-oo2-x06.google.com with SMTP id
 46e09a7af769-862990b7bbbso309464a34.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:08:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797520123; x=1798124923;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1qMndYyeHVh/nKYBXkteKIc2i4fvZw4cBXODygzwocY=;
 b=GVW0FXfredKdkZLwfDeCnDZIdBKjA6Os4Ntli0DJOxrPajeBIOX1QVGtFlSO9CYKTS
 obCdQFgcGgELKOqQkLyJ69nozOm7v8fCfvmTy/7UElOIjYDUI1/6OaPY9K1XMN0x9cEl
 R9c/irfV1+6wlBZVxOeMASZvVI1mz7lAJ4As0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797520123; x=1798124923;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1qMndYyeHVh/nKYBXkteKIc2i4fvZw4cBXODygzwocY=;
 b=E/ZMO82fnTwhrf1wJvzZSp5hL0+RTHDYVlw3ThiF5kimiJ1gKDSSPwXdLUGAhUqKh+
 QRvR7xzCUIRnImWttUB0mwz0cPiqNPsaS8Q5/W5Oushz/YzYFzfPhLnCLgja35DSoRaG
 jPGaZO1LEDTzn657APy87FQAdecPdsmZV3kiozyYwlryaB30JGP5MhauqcQZWgXnrBuK
 GDNWi0RQK49BTGm8LbE9uZb761vJI6kfDgZm2IrGecHhMNAS31yyGAc3ooRhTuALTZle
 LnGyMPMCZa3mT9V7QlCUyPU5nm6yn7VsHzd94tw0Rfvx0467Tbp0yPfq0whhXg1W26TL
 OwhA==
X-Forwarded-Encrypted: i=1;
 AL+hErGq3204Gl0vrBav8xUgJqU+YwBjjwBWeuCJttsptbc2yaN02bTU9xg7W2ln4xnyWDykv6NFELs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEoYbkQmIDbgTxf2ajlS31xUOH0cqzRKwhjNVBXpK6kffWL3IJM
 +cnxpf6dpdW4Chzam21qUfFlUm1qsxv53faOvjh0PnRHDSRBXI/BJWnVUSRyKOzizNg=
X-Gm-Gg: AZFdTZfLeaF1z0y2UqlSS/TBcHCfndT5iAH2pbTxoQiE1r1a70KK5kTTz8S5b0+UY7S
 PxbrS2RV4oqka4tNrJIsqKehMTOPkfxedum6MmBmbEGHV/65alkh26NKUzSSzZvgW5M1gRSKIj+
 Ocynb3qCM9Ktvfg9vMQgKVM30ruZEfRGhmheu+LO8U4n2zdYjK1ehUGK0fOykUDAlH8bXbI/ewy
 uCAp5zcPkk1aGbNrZ42WV/wvzKTwHEhK77erN7SKtLzckgtuQ0MZZ5+u3XvdoyqV3aU+C7WRVx+
 0rHNKNdINq67NdlN/dHfyGQcPFNuAy6jHv/hUi5ZUmplq8R9eD+4/FLslo4ViCwTffokJBp4HlZ
 8WzDaVo1q19S0GPBz5xPx6+f6d17HKuWjOu8YsCo8RpEDYtUwu9HSzChVGeYeEnF+c4gBFI+uEb
 OhnKTNnX3Xs0xSfqUIHsQl/QMtV1cjmtnci/llKCaB986ViKuQR1SZwWWBR3LAiy42eGejTofc0
 UnVuJuQT0OzVuESef1Z4OXjiwslFAhN41zN3D9FYj9q2zhdNrs/EUy2MbzhBB8puWFGT0F6CWk5
 2nLWV4/gisr1OJLMzIrZVbJHVMUYwjhX/oA0eobBr/NdeE3l0kl0Mu6aHbtS47aohxBx+aThx+2
 GBvNd0fI9FYloPChG/jbdxYge1c9N55HIrlBPNpdLEg2cMxdrDJiuisnrUZwATF12DkxKEoyytV
 B0oWwiWI7c3yZeq4tkWbueBQIcIJ2g1Xslw2LK5P0LzFzMzGJxyQ9QyP41E011sJCn4v39nrx6P
 A==
X-Received: by 2002:a05:6870:1435:b0:43b:b245:30ac with SMTP id
 586e51a60fabf-50c8c1aac72mr1610610fac.16.1797520123246; 
 Thu, 17 Dec 2026 07:08:43 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-5083886ea2bsm6443175fac.16.2026.12.17.07.08.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 07:08:42 -0800 (PST)
Date: Thu, 17 Dec 2026 09:08:40 -0600
From: Tom Rini <trini@konsulko.com>
To: Shiji Yang <yangshiji66@outlook.com>
Cc: suraj.hanumantkakade@amd.com, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] Makefile: tune LZMA compression parameters for smaller
 binary
Message-ID: <20261217150840.GD3263933@bill-the-cat>
References: <20261216152504.GV3263933@bill-the-cat>
 <OSCPR01MB1501918655B99FCDDCCBE129DBC5D2@OSCPR01MB15019.jpnprd01.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="ET+N46k+ZQICys5B"
Content-Disposition: inline
In-Reply-To: <OSCPR01MB1501918655B99FCDDCCBE129DBC5D2@OSCPR01MB15019.jpnprd01.prod.outlook.com>
X-Clacks-Overhead: GNU Terry Pratchett
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--ET+N46k+ZQICys5B
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 08:02:37PM +0800, Shiji Yang wrote:
> On Wed, 16 Dec 2026 09:25:04 -0600, Tom Rini wrote:
>=20
> >On Wed, Dec 16, 2026 at 10:01:00PM +0800, Shiji Yang wrote:
> >
> >> When xz-utils exists, use xz --format=3Dlzma with lc=3D1,lp=3D2,pb=3D2=
=2E This
> >> reduces the image size by ~3 KiB for gardena-smart-gateway-mt7688
> >> (274128 --> 271138 bytes). Legacy LZMA utils lack support for these
> >> options, keep the original lzma as fallback.
> >>=20
> >> Signed-off-by: Shiji Yang <yangshiji66@outlook.com>
> >> ---
> >>  Makefile | 4 ++++
> >>  1 file changed, 4 insertions(+)
> >>=20
> >> diff --git a/Makefile b/Makefile
> >> index b7e0cf5dc12..2ba1a6cc719 100644
> >> --- a/Makefile
> >> +++ b/Makefile
> >> @@ -1359,7 +1359,11 @@ quiet_cmd_pad_cat =3D CAT     $@
> >>  cmd_pad_cat =3D $(cmd_objcopy) && $(append) || { rm -f $@; false; }
> >> =20
> >>  quiet_cmd_lzma =3D LZMA    $@
> >> +ifeq ($(shell xz --version >/dev/null 2>&1 && echo yes || echo no),ye=
s)
> >> +cmd_lzma =3D xz --format=3Dlzma -c -z -9 --lzma1=3Dlc=3D1,lp=3D2,pb=
=3D2 $< > $@
> >> +else
> >>  cmd_lzma =3D lzma -c -z -k -9 $< > $@
> >> +endif
> >> =20
> >>  cfg: u-boot.cfg
> >> =20
> >
> >This is interesting, and I can see similar results too. How did you come
> >up with the lc/lp/pb parameters?
> >
> >--=20
> >Tom
>=20
> I noticed OpenWrt uses these parameters to compress the Linux kernel:
> https://github.com/openwrt/openwrt/blob/fd8b60429dd515cbcf580a1b89774ba5b=
c5a3d8d/include/image-commands.mk#L600
> Then I did some tests and realized this combination of parameters
> is optimal for the program binaries.
>=20
> Test results:
>=20
> parameters     size
> lc=3D1,lp=3D2,pb=3D2 0002564c
> lc=3D0,lp=3D2,pb=3D2 0002565b
> lc=3D2,lp=3D2,pb=3D2 0002568b
> lc=3D0,lp=3D2,pb=3D3 000257fc
> lc=3D1,lp=3D2,pb=3D3 00025812
> lc=3D2,lp=3D2,pb=3D3 0002589b
> lc=3D0,lp=3D3,pb=3D2 00025a3e
> lc=3D0,lp=3D2,pb=3D4 00025a93
> lc=3D1,lp=3D3,pb=3D2 00025aac
> lc=3D1,lp=3D2,pb=3D4 00025aae
> lc=3D2,lp=3D2,pb=3D4 00025af6
> lc=3D3,lp=3D1,pb=3D2 00025bbb
> lc=3D0,lp=3D2,pb=3D1 00025bc1
> lc=3D0,lp=3D3,pb=3D3 00025bdb
> lc=3D1,lp=3D2,pb=3D1 00025be1
> lc=3D2,lp=3D2,pb=3D1 00025c25
> lc=3D2,lp=3D1,pb=3D2 00025c37
> lc=3D0,lp=3D1,pb=3D2 00025c6b
> lc=3D1,lp=3D1,pb=3D2 00025c6f
> lc=3D1,lp=3D3,pb=3D3 00025ccd
> lc=3D3,lp=3D1,pb=3D3 00025dd4
> lc=3D2,lp=3D1,pb=3D3 00025ddc
> lc=3D0,lp=3D4,pb=3D2 00025e0e
> lc=3D3,lp=3D0,pb=3D2 00025e38
> lc=3D1,lp=3D1,pb=3D3 00025e4b
> lc=3D0,lp=3D1,pb=3D3 00025e88
> lc=3D0,lp=3D3,pb=3D4 00025e8d
> lc=3D2,lp=3D0,pb=3D2 00025eba
> lc=3D4,lp=3D0,pb=3D2 00025ed6
> lc=3D0,lp=3D0,pb=3D2 00025f4b
> lc=3D1,lp=3D3,pb=3D4 00025f4f
> lc=3D1,lp=3D0,pb=3D2 00025f51
> lc=3D0,lp=3D3,pb=3D1 00025f62
> lc=3D0,lp=3D4,pb=3D3 00025ffd
> lc=3D3,lp=3D1,pb=3D4 00026008
> lc=3D3,lp=3D0,pb=3D3 0002602d
> lc=3D2,lp=3D0,pb=3D3 0002604f
> lc=3D2,lp=3D1,pb=3D4 00026054
> lc=3D1,lp=3D3,pb=3D1 0002606d
> lc=3D1,lp=3D1,pb=3D4 000260a9
> lc=3D4,lp=3D0,pb=3D3 000260b6
> lc=3D0,lp=3D1,pb=3D4 000260c3
> lc=3D0,lp=3D0,pb=3D3 00026124
> lc=3D3,lp=3D1,pb=3D1 0002612d
> lc=3D1,lp=3D0,pb=3D3 0002612f
> lc=3D2,lp=3D1,pb=3D1 00026169
> lc=3D1,lp=3D1,pb=3D1 000261a9
> lc=3D0,lp=3D1,pb=3D1 000261b2
> lc=3D0,lp=3D4,pb=3D4 00026298
> lc=3D3,lp=3D0,pb=3D4 000262b7
> lc=3D2,lp=3D0,pb=3D4 000262f5
> lc=3D4,lp=3D0,pb=3D4 0002634f
> lc=3D0,lp=3D4,pb=3D1 00026359
> lc=3D3,lp=3D0,pb=3D1 00026362
> lc=3D0,lp=3D0,pb=3D4 0002637d
> lc=3D1,lp=3D0,pb=3D4 0002639c
> lc=3D2,lp=3D0,pb=3D1 000263a5
> lc=3D4,lp=3D0,pb=3D1 000263e7
> lc=3D1,lp=3D0,pb=3D1 00026400
> lc=3D0,lp=3D0,pb=3D1 00026409
> lc=3D1,lp=3D2,pb=3D0 00026507
> lc=3D2,lp=3D2,pb=3D0 00026541
> lc=3D0,lp=3D2,pb=3D0 00026544
> lc=3D0,lp=3D3,pb=3D0 00026942
> lc=3D1,lp=3D3,pb=3D0 000269f7
> lc=3D3,lp=3D1,pb=3D0 00026adc
> lc=3D0,lp=3D1,pb=3D0 00026b0c
> lc=3D2,lp=3D1,pb=3D0 00026b46
> lc=3D1,lp=3D1,pb=3D0 00026b71
> lc=3D0,lp=3D4,pb=3D0 00026d42
> lc=3D3,lp=3D0,pb=3D0 00026d76
> lc=3D2,lp=3D0,pb=3D0 00026db7
> lc=3D4,lp=3D0,pb=3D0 00026de5
> lc=3D1,lp=3D0,pb=3D0 00026e87
> lc=3D0,lp=3D0,pb=3D0 00026ec5

Thanks. Can you please do a v2 where you mention we're borrowing this
idea from openwrt?

--=20
Tom

--ET+N46k+ZQICys5B
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayP69QAKCRAr4qD1Cr/k
CnojAQCvklGE8BMfiXheS2XJE7S3NeOrSoupy0+GEwOg1dVmCQEA9FyuCXLUf5cH
2u53QT99Kf08wC+WUYVaGqxe8R0cfg8=
=3tb1
-----END PGP SIGNATURE-----

--ET+N46k+ZQICys5B--
