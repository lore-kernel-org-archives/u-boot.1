Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6CE9606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 14:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LgXrSO07;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItwH3Arr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AC96140A46;
	Thu,  3 Dec 2026 14:03:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0Ik5AJE0J-FI; Thu,  3 Dec 2026 14:03:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D761940AB9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796306593;
	b=m6Mrso2wagWjjU9oF/miDNdY1LLY40ejbZdONBa/SeIty4Z9OGTRCn1O9UJ9Q8azgvh/
	 rAEPTDkZuoWOjeKv73U4VZRqqLkGX83dmNm6ozx9XCOeTd7ozFF3hBe7DvJGpwsUtdJCz
	 7AuZipnIC8EN9B+32DRninngn12d+pfgd3/lPTopAJJNELPa4aXxERMs0GkY8dkArg/8p
	 TMIiLBqlRgnflcIaIkHTULFhvidUsEXo7MP0U0Mniapn4cNM/fqH+hBpbtWS3LkpOcMis
	 fWth3jtDrk3Ec313I3e8TOZDQrX1A2RzEijXxDcss70IVrgReDP+on2uMg1WfK4ikYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796306593;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rGSHiT0ZgDnRTsP5Rbulfuko5+qG07/Ts7Tp2p0+52Y=;
	b=eG/v10mnV/MWwkvORwx+NcpzlFS4YyTaKitmGojMFcdcv1yD0N5ylwucHlOBsyvIlNZC
	 G0zKQJqPtyfSaXC4xY9/OofO3TpYdi60ySMNTPokCjI2QpvjBCv3GrFm+FzKstHPrnGDL
	 KgZwqDdYJLxqrdsxTFGrFCYNcnSmPPXE8awKl2b9IPyV0ToRpdcxM0UGQorViMpHODnLX
	 Gg7CKi5rNaABBE11VpAgi4TCCsvYY1ZOk6wgFiKp9mLRti1TwCLXWasf5+EZUR+M4CXyi
	 pjJzPjq37FHBzo1lOO6A65+5lWR06sOFVXBF8AHkkLrSBsnC6xMPn1nBOBOS07w6Oyw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ItwH3Arr;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796306593;
	bh=rGSHiT0ZgDnRTsP5Rbulfuko5+qG07/Ts7Tp2p0+52Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LgXrSO07Adr7traZlyeFB4gv++w38sU97OAW8aEHkkX+w8y3rh5tffgS71RkZkn7k
	 vI7hW4sHEMzTyq6jh13PgKcQkw/c60D8mVy3ZHgKeh0cXZct6hzwua4ohIbs/UhZGJ
	 oaEJ8258tJXiezED+7gnG9WUX2j/brNJ/p4ancTmeaCX7xqBWO6FWEgu01nujWthr+
	 mVN/mQCSsft5I0YoLi4j6/BmFSB6FZkCGHslvqkMudEr69o1VMWgI0/ExpH0sPqTWd
	 TNiuNBiJ4rbJp65TAIilt/qMVMfKDxjck1lAgK++SgKSmVIkjgeu4+05Yee6EELWrD
	 2x9k1ZvSK1POA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D761940AB9;
	Thu,  3 Dec 2026 14:03:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0EF20109
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:03:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E98C740A1B
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:03:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dclum23ZMg4J for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 14:03:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3CE19409C8
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::f34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f34; helo=mail-qv1-xf34.google.com;
 envelope-from=pbrobinson@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=ItwH3Arr
Received: from mail-qv1-xf34.google.com (mail-qv1-xf34.google.com
 [IPv6:2607:f8b0:4864:20::f34])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3CE19409C8
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:03:10 +0000 (UTC)
Received: by mail-qv1-xf34.google.com with SMTP id
 6a1803df08f44-9213f004a14so184585206d6.3
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 06:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796306589; x=1796911389;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rGSHiT0ZgDnRTsP5Rbulfuko5+qG07/Ts7Tp2p0+52Y=;
 b=ItwH3Arrvm9ND/YenHebdpSn4CnHjmylLTvVwS6z7nG8YX6eMCWkFXktyJ4HOoacXd
 qIZ+BFt4K3B5ucocCoPvbf/vgwBbWtvIrrf0DUg3naOnCKL/by4Yynim/XWWhkudNGqa
 K/Ur14/bYQTVI9P5wNU/SIVztkwBjbK980HQQku2e37U96x+uatv2CnRkE0wycla8ypI
 CHkUpKyM/RBx03IWYQBtvdlny53pTWgU/K8pk3GVQ+/mB1n/0N8UgXPd3hX3UcdHQKHG
 iGt6rUvjnH8YiDanxNwfjaL5Hz4WX8GeoDgMynvhU/yDu9vfAO4SVusCgLIx91k27Po7
 +t0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796306589; x=1796911389;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=rGSHiT0ZgDnRTsP5Rbulfuko5+qG07/Ts7Tp2p0+52Y=;
 b=LxVKhFNswXgedPvRNGH7OWVEkjdjnCu3e3uJAyouNQP3jZ7ICIFxj5DHlMu3gx7C0A
 pUxsl+tAlgtfbX+O+zfP6yEFzecmor5g7/nEREpi60g9R0lfvT9uehRxKfKa5daQZaEf
 9i6MeJ3CLlVcv6FteWxnQ8O3TF0fXW5B5XOGU6synxJHt2ozNxa8jBGVCmaGLCVjC5xZ
 0yZYMPc6NWsTOoiv5ZUpd4YRPiX13a+y9zfPMDPFEEHZWxlReN3fqHK5M4eBx6ycjFJu
 HDhf2RIj3dbd4tHgxHj+0GX1dOnPO8OK4e2/Umpuw/1OhDyPNmRk+ZTxUzKsxyDLML3I
 prMA==
X-Gm-Message-State: APuU4Z/nqB2NvPeD31hD93pMXRSSK8sNlPna5PJkckhRBncpGXPEqcRB
 wcUloqjQCylXIYslxHKx7l26R/qyxak+PDuT0JIp8Iuv/dMZ+v1Ux1Qf6odwiH4bdNNHjsJgKOv
 HJMn5hTkkKQOMyvWHxESO9aifcL6rjQY=
X-Gm-Gg: AZFdTZfAlUHroQQ8T0Z3iGyJfaEp+zU0nutMDSYoNExy0xeEcdSTT5aas+Gh4FZHvuW
 A9pHe+vr2nYNUlqGOvjItwjE4fLgJFg3zVpO9KndNz+VPa6phhXBhkafrZmXUktccn3pv5ZENkH
 mvl+TT13FWVFMsriO8VscM7W80PAmw64eKBZP6WHUEFkIhuGprDI79wq60TYD+uRiY1SSFznFvg
 7Kufxysl/yb3fclNHZi1toJc7t7POdEXfL0Vc6YbI2GOEr4yYNEsy/OQdBy/6/oAW6OjODiQXVh
 SucMyqmahJTnT81a+MpHIN/747fXDoRmkv3jmbd6Tqps263MLoNBi+XdF1u7JR+DU6PbzSPGkB+
 4ZaB/L/j2E07JELrciDjcCUP5oRWyq89nyOYo+rga4aN53LWjEBGnA1SAC6T+Y2+Opt+A6/1pt3
 AaQ+gOCNuWeELfBpYtVI4BhMh9wKXenJ+myt7lntUDCoN+3dia1O8o/8zOHi7OCGvUN8YtYHaSO
 Ogk61f5WqLCCJc8GoFhujybxJ7C7OASvlE=
X-Received: by 2002:a05:6214:4a06:b0:921:5914:29c0 with SMTP id
 6a1803df08f44-9216598ab3bmr574842326d6.29.1796306589388; Thu, 03 Dec 2026
 06:03:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <a898b98a-10e4-435b-a9ba-7e4955f3529c@nokia.com>
In-Reply-To: <a898b98a-10e4-435b-a9ba-7e4955f3529c@nokia.com>
From: Peter Robinson <pbrobinson@gmail.com>
Date: Thu, 3 Dec 2026 14:02:57 +0000
X-Gm-Features: Aa3M54q26FkHuo4e3fDNOxHDsCYjtsBs4-MGNHD-SOPYKuxW-NiuS4XussnvFmg
Message-ID: <CALeDE9M24jHTH6RugU32D_oo4nRvD+Q82dhQ59eKE+AA0g8zNw@mail.gmail.com>
Subject: Re: EFI support for ubifs?
To: Michael Lawnick <michael.lawnick@nokia.com>
Cc: u-boot@lists.u-boot-project.org, heinrich.schuchardt@canonical.com
Content-Type: multipart/alternative; boundary="0000000000002b1a290661bb38da"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=0.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000002b1a290661bb38da
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 13:20, Michael Lawnick <michael.lawnick@nokia.com>
wrote:

> Hi,
>
> is there existing or someone working on EFI support for ubifs?
>
> We are using EFI_SIMPLE_FILE_SYSTEM_PROTOCOL which is currently mapped
> to ext4 on U-Boot startup. In future we might need to boot from ubifs.


Actually I believe it's actually VFAT, that's the only filesystem that is
mandated by UEFI.

--0000000000002b1a290661bb38da
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, 3 Dec 2=
026 at 13:20, Michael Lawnick &lt;<a href=3D"mailto:michael.lawnick@nokia.c=
om">michael.lawnick@nokia.com</a>&gt; wrote:<br></div><blockquote class=3D"=
gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(20=
4,204,204);padding-left:1ex">Hi,<br>
<br>
is there existing or someone working on EFI support for ubifs?<br>
<br>
We are using EFI_SIMPLE_FILE_SYSTEM_PROTOCOL which is currently mapped<br>
to ext4 on U-Boot startup. In future we might need to boot from ubifs.</blo=
ckquote><div><br></div><div>Actually I believe it&#39;s actually VFAT, that=
&#39;s the only filesystem that is mandated by UEFI.=C2=A0=C2=A0</div></div=
></div>

--0000000000002b1a290661bb38da--
