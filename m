Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7B2606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 13:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ikas8AIV;
	dkim=pass (2048-bit key, unprotected) header.d=e-labworks-com.20260707.gappssmtp.com header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z+XYem0u
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 96AAA606CC;
	Wed, 30 Dec 2026 13:37:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8VkOfKa0fJks; Wed, 30 Dec 2026 13:37:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BF762606A6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798637876;
	b=Cs2MWcs6QQ3LiIDaE5eYjrnBMJEo/jN7CMe8kowtLYDXle7oOGXPI3lokIANTp58WM/5
	 BrmRh/+k1hvQy1pDwcnAd8fivrjGho35pOp+tQvOaRJ07XXyMd8FSBV0vZMR+z1hY4hH3
	 ytlyoJ5qBcw6vlETAVcix0bKvOtSX+eYFYIm8RIyD1oABz/XY27DEoQBC2fvKeO7Ei4/R
	 U5L+iOzCDHFdaxlrXHGCNYW/jUiJk01T6EGQ3+p9Lt81ruWnw/sPmNjFT1v0uNxo1zga2
	 sHPd/s/9nsh001DqVOReNe2uHfzHqZ7cX6AbAxMhZjlmsDduzzbcUUZhbXM9qgYlfWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798637876;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=s5MeQACZ0K0lNheKo6u96iPaTPsXVz76SiQ3EyV6oU4=;
	b=hwE/CoMADgPJUEjdbN7udoktoNCB1qwEFqN6EGbx1FNxiSdceiTQhsNcsw2u45F5S88+
	 DwkaKhRfWdqob1vpj5jceBtIfwxbA4BJCFXu0sMen5/ZyyPwyYnpgWEoC/LvtiBOND2Pi
	 TaNzZyVordFpWykie9uFFRl1bFdjS9w0YIRU1gSF36Pw/RzKeCLKN/WxLS705VYshrbim
	 GjsVK/JKW2xLJjPdXHUNh1H1F4p0hBrpIvdJ/vXoL8qpqOuCu5smymIa9YZyaFGrOe5Pe
	 ku1XK8lrBcg7EXlw+/LE4l+1ONpOEcxjfgJwxMTx2DfYu6enUVDiBlvZYFVaMzOrwYQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798637876;
	bh=s5MeQACZ0K0lNheKo6u96iPaTPsXVz76SiQ3EyV6oU4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ikas8AIVK9t3SBm1rR2eHErRsfdpV/ydALWjOCoz4tisMfH1gy6MPgTLT3DJSj6XW
	 eEQbnrwQHzcX+G4dza/mTI8Pp7nCD+e4kj5YDfk6+HGVmvL56u2qVIawsfuobwkjuC
	 RLTMVvmK9Oj12e6WPKv2pNfxjGDlJEQlOSxCpivXNpMa8+PvGjmK8kS/9cIMtJ5eaN
	 L12oc3EMCI/SR5lvS+A5RgatMnkDNDA/4YVr9+MkUZXJtCXZlTklunKKqgUBdIiId0
	 VY6Jm386+GYXR4pMkCVtNBG0zc3IhgfyHCdC56QywDwgqgRwngh5M1121vhnFt/V9H
	 ErE+eNRClZBDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BF762606A6;
	Wed, 30 Dec 2026 13:37:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E4F561A6
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 13:37:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D64C2400EF
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 13:37:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M7UwSrpkBC3f for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 13:37:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B507F400AF
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1131"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1131; helo=mail-yw1-x1131.google.com;
 envelope-from=sergio.prado@e-labworks.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=fail (p=none dis=none)
 header.from=e-labworks.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=e-labworks-com.20260707.gappssmtp.com
 header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=Z+XYem0u
Received: from mail-yw1-x1131.google.com (mail-yw1-x1131.google.com
 [IPv6:2607:f8b0:4864:20::1131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B507F400AF
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 13:37:52 +0000 (UTC)
Received: by mail-yw1-x1131.google.com with SMTP id
 00721157ae682-8b8f37c79b2so70931287b3.1
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=e-labworks-com.20260707.gappssmtp.com; s=20260707; t=1798637872; x=1799242672;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=s5MeQACZ0K0lNheKo6u96iPaTPsXVz76SiQ3EyV6oU4=;
 b=Z+XYem0u7+rryHqyAYnMHCfW4Qlg+RuIrRogsimVvJbI1dfFqxuP2N/FW+qS2RKjgn
 BpVxiO6T3kd9GBRmJBvkGqa72ackTfipmNYd5BrSe4kZ8q5en7CfBOORqCFToMHkuF4w
 4l1EwqpVSMRleGObn4xu8YB1Fkl/URxqhAFV/PtjTLcjGf6S8W9F0Xb9MUw0EK79b8q/
 L8POm+N9PtZMGkVBCwKNKthiQwSlM5i4LO1aubKHG3Fzz6TMGgG6M8YY/1FlTHnFtmSx
 H2oUFkipuw+btv3r+RUoFW0WMklYpyFnM5L7JgKNyfI/uw9NbJLO0im04NUf8bMLHvZD
 gMDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798637872; x=1799242672;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=s5MeQACZ0K0lNheKo6u96iPaTPsXVz76SiQ3EyV6oU4=;
 b=n/Xi/asscXp1IwsDKxu+xkfD1CZtwdg5JXT82OzOCWekkv6ZCp6iMzVDsYr4RQgRd+
 vyE/pYNiOollzUBEJtoC+VKztzsK1/Cm2DRsBgTGhFTZ+JScgbLVQG07Z1+vLN6428gK
 O8efbM745ueRQ2hMm3mw+f0fNR5tWxBuGZHd7uiKytcFDxC63JupabnYBklitX5tGSSO
 RNLDFJvIx+5SoDrdAPMgbsQ5KSBtnu6i9gmzHp6oZjKee/h9rheDooCIEO9wW0MdfsH9
 zXo/e+bzmvJTJGItANcqnEK8g4x7uf4cKp16442bupLklDbiVhmY5icrCMgCwkfHAhmj
 0t2g==
X-Gm-Message-State: AB4q+uHCZvBF0GPMmdBts/42a7syItzwsCKRAalj7Kemki1RRhFKGGzw
 Oz47DZ+B0UboKPrN0Knm4B3Rtdg8cAXcV80VbCITI8tVeV2fHfMXSq6iDCRMv27lIzno//d4BEt
 IPVr5F8C2092iELVTqZqLswe4KZA5Q1yGfyqvrb4z1A==
X-Gm-Gg: AZFdTZdVYY4NJb7xFyBjrTt3oD1V5RnEluXGwu5CWVdNj1THbhZ7vJ7Qs4FACacdSXG
 /3da6QLWIudishKssPO1uJUji1Smj+yztRVS5O8Enbn1N9r6AHt9qnQx6FjVYEAv8cQf5gHKkA9
 3KkZtcCeYWgzq66vB7MGndLG7gjvcxEWIeLjjZS1xBZO8t9nFumDYMDdRrjRnKXVlOK4+CdTLiH
 AzWunse8btAvYdbUo5sBaHBOSyn7FG/cQAqtY6v3CRFVKf307i70s7l1W09MqVYXnTBnaX7OPcT
 7RilKXWIo0pO6+LwmcAZ+GUZKI5pSTkuSkh5YYWWa/EYTge+zRBODTqtLy1GkYAeYQDYFL8HuCJ
 8YLIBAz3dQWcsu4MYsOAQI8PCZbtAmD+bHSys0lEIP2JF2fHB5Z8EtYNVnmnV8fClIK7MMwUM+t
 Q61siI4QYif/qD9++745jh/O3nq24OLF3DsFQyL3Jlsg1ncgE3rQWnnJYShcc5jbRBHVANDhib
X-Received: by 2002:a05:690c:6181:b0:8b9:729:e7e1 with SMTP id
 00721157ae682-8b911a2a5aamr96605727b3.13.1798637871808; Wed, 30 Dec 2026
 05:37:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117091521.3743071-1-sergio.prado@e-labworks.com>
 <179616780029.3054856.1353799386584749513.b4-review@b4>
In-Reply-To: <179616780029.3054856.1353799386584749513.b4-review@b4>
From: Sergio Prado <sergio.prado@e-labworks.com>
Date: Wed, 30 Dec 2026 10:37:35 -0300
X-Gm-Features: Aa3M54qGDrq9PwFDQLiqK7NDOgz-Rc51py8IbVOm-93RlYJdJL05DJzwu08kQ80
Message-ID: <CANu7NGspYky_ZAg4W-S7N6Yc_sMjMT-segT_nbfU2WMkxPaOxw@mail.gmail.com>
Subject: Re: [PATCH] binman: nxp_imx8mcst: allow enabling fast authentication
 via environment
To: David Lechner <dlechner@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, sjg@chromium.org, 
 alpernebiyasak@gmail.com, festevam@gmail.com, sbabic@nabladev.com, 
 uboot-imx@nxp.com, marex@nabladev.com, jeremie.dautheribes@bootlin.com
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

Em ter., 1 de dez. de 2026 =C3=A0s 20:30, David Lechner
<dlechner@baylibre.com> escreveu:
> > diff --git a/doc/imx/habv4/guides/mx8m_spl_secure_boot.txt b/doc/imx/ha=
bv4/guides/mx8m_spl_secure_boot.txt
> > index 163e6c600a2..774c7a49d8b 100644
> > --- a/doc/imx/habv4/guides/mx8m_spl_secure_boot.txt
> > +++ b/doc/imx/habv4/guides/mx8m_spl_secure_boot.txt
> > @@ -180,7 +180,7 @@ Note that environment variables override DT propert=
ies.
> >  +--------------------+-------------+----------------------------------=
--------------------------------+
> >  | nxp,img-crt        | IMG_KEY     | full path to the IMG Key IMG1_1_s=
ha256_4096_65537_v3_usr_crt.pem |
> >  +--------------------+-------------+----------------------------------=
--------------------------------+
> > -| nxp,fast-auth      |             | enable fast authentication method=
                                |
> > +| nxp,fast-auth      | FAST_AUTH   | enable fast authentication method=
 (FAST_AUTH=3D1)                  |
>
> Should we mention that FAST_AUTH=3D0 disables here?

Yes, I will document both values in v2.

> >  +--------------------+-------------+----------------------------------=
--------------------------------+
> >  | nxp,srk-crt        | SRK_KEY     | full path to the SRK Key SRK1_sha=
256_4096_65537_v3_ca_crt.pem    |
> >  +--------------------+-------------+----------------------------------=
--------------------------------+
> > diff --git a/tools/binman/etype/nxp_imx8mcst.py b/tools/binman/etype/nx=
p_imx8mcst.py
> > index 02ef9c25586..860b6323fbd 100644
> > --- a/tools/binman/etype/nxp_imx8mcst.py
> > +++ b/tools/binman/etype/nxp_imx8mcst.py
> > @@ -80,7 +80,11 @@ class Entry_nxp_imx8mcst(Entry_nxp_imxcst):
> >          self.loader_address =3D fdt_util.GetInt(self._node, 'nxp,loade=
r-address')
> >          self.srk_index =3D os.getenv(
> >              'SRK_INDEX', fdt_util.GetInt(self._node, 'nxp,srk-index', =
0))
> > -        self.fast_auth =3D fdt_util.GetBool(self._node, 'nxp,fast-auth=
')
> > +        fast_auth =3D os.getenv('FAST_AUTH')
> > +        if fast_auth is not None:
> > +            self.fast_auth =3D fast_auth =3D=3D '1'
>
> Should we be strict about the false value too? I.e. FAST_AUTH=3Dy would d=
isable
> it right now.

Agreed. In v2 I will accept only 0 and 1, and raise an error for any
other value.

> > +        else:
> > +            self.fast_auth =3D fdt_util.GetBool(self._node, 'nxp,fast-=
auth')
> >          if not self.fast_auth:
> >              self.csf_crt =3D os.getenv(
> >                  'CSF_KEY', fdt_util.GetString(self._node, 'nxp,csf-crt=
',
> > diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
> > index 567ffa96b2b..07c89f68562 100644
> > --- a/tools/binman/ftest.py
> > +++ b/tools/binman/ftest.py
> > @@ -8252,6 +8252,55 @@ fdt         fdtmap                Extract the de=
vicetree blob from the fdtmap
> >          config.read(cfg_fname)
>
> Should we use _ReadNxpImx8mCSTConfig() here too?

Makes sense. Will do in V2.

Thanks for the review!

Sergio Prado
