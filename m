Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 805E2606A6A0
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 18:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OONxYPsc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DV9LUPmF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3F7F340CB0;
	Thu, 10 Dec 2026 18:09:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N67PZxbwK1Gg; Thu, 10 Dec 2026 18:09:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 81A9C40CA1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796926159;
	b=SSl44lRlZjB2Zms049JJN/6ebAKzjHoKG/Pep2kL8egRGjYt6IIsPbuptwUrE/vYEFDl
	 CXIBgjr+nt/TRD6AnPvLvVzvzwlm4v1Wa6YrwoNG1IgvJBHRkqsMeQV5CJ+Fp+CNmCpYl
	 qLTLE46mT8JcOybQpR7GyVxS9AWU1FEw9IUj7+ogijJHG50AXWZyvzoBkNahCC45oKRSc
	 Tag2OFTVM1hhmuu4eZrxWKU5U6+awFo3OQZ2tlsAM+l3YSMOozxUdri3qDoze0yRAxGbr
	 NvwCDenRPrcjShQIaLKEa0KFsw8TjHyOhrysfDdiDBDpzvHYTE6KBy3C8S0ekdsRGeQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796926159;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Virus-Scanned:X-Virus-Status:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Xfbi6aQso76oIuBwUgnKI51uZf1z4sTiyCHHxOJmhBg=;
	b=q120ybyCQs56cfIQQgm9pHVNwhnhkxtQnS0h2dnrmLZN5323QU+GFQeRFMXsXDHz4kHm
	 YyAc14iVMxh0OWIdVbEHBiQiMIpfMHQ40trkgPIIw85Z+FYWXEhDFLbZsEnipqT/DIXVX
	 8UYnY5zqdVa7R2IFHBzCru7QC3xSF49ZWhH2taNZwAJKA03NPWJGdT/7fiSow4NExql9Z
	 iNK21arpSGmqTBhNlZkmZmZ2/XovG/91uZwgndyj/LuApk71CI46NX34i5b0ytyzkmTpX
	 N2t25VYXu6esH6FRtxzRmehyqqEDD3L2YbisRRSC34AFEQf2Ma9Yf87jTW5RXPkkdxA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796926159;
	bh=Xfbi6aQso76oIuBwUgnKI51uZf1z4sTiyCHHxOJmhBg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OONxYPsc5GCn1Jdt+aOuSwfuWntZjqkkBM+bTcsIXrmfY5fVV+g+lzbU7dsa/CFAo
	 zHFabPp7lVVzJiRaG+w+t+rP3p+A8+xuqQSuDm5TUA8/65u5Ws1n22isGJV/+vnbm4
	 XUgdR5EwnLnr/WzmIaRauUCBEId+MHpFfHK0yA/P86foU9JvpjYYfTtbypMmCaP6eN
	 j2UA2t+UCvGUpbX/3R88fav627RPibi+F8mwsxCMfhdO0lq4wsMZ8YN58JAZriIM5V
	 eKkfYktRglXBXYx9okXAJHlAwn0fS0/zxLQLP54k4S+zPad1+XUcyHA7XQMki89pSL
	 Ok9vL8sSzfLRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 81A9C40CA1;
	Thu, 10 Dec 2026 18:09:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 86815426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:09:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 782E360B27
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:09:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fMm3tPyjbev0 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 18:09:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 561F760B0F
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=clamor95@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=DV9LUPmF
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 561F760B0F
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:09:16 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 97BB8847DF; Thu, 10 Dec 2026 19:09:13 +0100 (CET)
Received: from mail-dy1-x1329.google.com (mail-dy1-x1329.google.com
 [IPv6:2607:f8b0:4864:20::1329])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 4183883108
 for <u-boot@lists.denx.de>; Thu, 10 Dec 2026 19:09:06 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=clamor95@gmail.com
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-3874cf7625cso3741eec.0
 for <u-boot@lists.denx.de>; Thu, 10 Dec 2026 10:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796926144; x=1797530944; darn=lists.denx.de;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Xfbi6aQso76oIuBwUgnKI51uZf1z4sTiyCHHxOJmhBg=;
 b=DV9LUPmFpmH1njD0LyTuqYe0Id4IJ0IOorbsM7QOgFdnbfak7G/Sox7oigwPCM20d2
 s7ORx10/RvOEgMhGWftppMtG4d+38pOIPyiv6SV21W9n48yE2Fo/NhTxgFvBe4oeIpmF
 4mpfDj+sq/KR6ii7vILfx/98nbCN/yOT1YAXp2sZ+M4ojKZpXAHeIxGdR6OB51H/3qpq
 OIMOTQC/CpzpcbLQdDiRt9nz/XP4zDh6RUKusoest1WGFHCWQiRdm627ewSr/LCoJkwI
 rZ3pAc3Uk1odxk0goUrasVkBhnlbfckE5i/KIEIRnX6s9Qdp8oBwzpcF+7nnFScoeQ2O
 8UNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796926144; x=1797530944;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Xfbi6aQso76oIuBwUgnKI51uZf1z4sTiyCHHxOJmhBg=;
 b=Ki0mfwPc38lyBGTjFBJIPusSGnv5V7LWSzU7ys4AmMDseQYgkWUfS68NO5TMqso4s4
 sHc+OdUTPgttyRx5MrDmKgjUUwqDv6oMh4G3k4fxNWpbEEkOAbfU/Xj0xZQVxa396Z4f
 gfBGeHh+xPbWLiihysC4OUM4dGV3xZva6P24+QWzMrYS5t+lZX8uF6ubqPiV0HN+D3wY
 Z1GxM/7oUxIsv65mnomBBEDYnY6xZ7un+O6ThdnuxyFoSRpokpxGpyn9Uon9xnyl1wBW
 /u1qkTOuOcdnP31yxDEISjln7G0qSKeQ9Ar6RtCk9F4y8SKcSl0Ooae6yho+m2co5jHs
 zdvg==
X-Forwarded-Encrypted: i=1;
 AL+hErHJWAKnMI/P/KK4vHnTrNaBUXxk3GvUx1IhLglKSv5jCCWSTPwbhHcoj8hM77dOR0VR9WHXvdY=@lists.denx.de
X-Gm-Message-State: AB4q+uG2972mAzsib9IOQBxWFle9r3BXM8DdBnndnWe1JfTs3eyCrBA+
 rH+sYV7EghNiw27cNWcw7fDm/Ieh8yT2kB0RSv3FXIdODGnNPNrgS/+L9aWnnJili76nzkqLKLs
 3ZB+zLlvfkgDjOlXorubxNLLX3jFuaWE=
X-Gm-Gg: AZFdTZeBK6wnI9ZEyqDEy/mCMD5jligfks4d1XQkp3cknkgpyntLhbNyhwkTB9h5wm/
 QRs5JFYjYzba8PMWF6YbdtKgRx7P2DDoi0Vp6VDdgI1T68dQBtHoPmQrW6vTOSFd5tMkDSLMtaO
 +NgRN2TexSb83urDIfJFGYcBU+b/3j2bEDdIqPU79qSFSPfOp4zglW/5w+5dRRRZMz1VGvBsRkc
 EgbPLrMhTbpv3/rExXDzneWFrqcJ2G68R0mTj/hcQG6zsPTKwe/hFtYK+W9nLnjm30kxI+PdjCn
 c0smKUREnIqd/Dm00M6Hu/ItLhJFi8VzwTJ4YRzVzrSur1hu0uLmGZ4dK6oOASWq/ASsMQ++2v1
 UNytztq5HnQEkx87JN2mfwDchlWbKleq7xrdU8tfXA8K74xclZp1xEUOtt4oUbROe9DFdz95upa
 sRgK8G9nFMvobN0jN7KH0eivsSYAv1vw==
X-Received: by 2002:a05:693c:2207:10b0:386:5adb:ac25 with SMTP id
 5a478bee46e88-389bc59e4eemr6369203eec.22.1796926144264; Thu, 10 Dec 2026
 10:09:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210151926.134574-1-clamor95@gmail.com>
 <xhkdbik11nmsg.fsf@mkorpers-koolstof.csb>
In-Reply-To: <xhkdbik11nmsg.fsf@mkorpers-koolstof.csb>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Thu, 10 Dec 2026 20:08:52 +0200
X-Gm-Features: Aa3M54oL2RjA7f8fZ4jhZiStJAVaTNkcY0BLAGMke32jyvmKASv-l0rtxccXrrY
Message-ID: <CAPVz0n0BXoXDiOsOChix5Rr-PG0SziDBQxaq2mU=RNJHSRudEw@mail.gmail.com>
Subject: Re: [PATCH v3] fastboot: Add board_fastboot_flash/erase/get_part_info
 hooks
To: Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: Thierry Reding <treding@nvidia.com>, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 =?UTF-8?Q?Jonas_Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>, 
 Ion Agorria <ion@agorria.com>, Peter Geis <pgwipeout@gmail.com>, 
 Guillaume La Roque <glaroque@baylibre.com>, u-boot@lists.denx.de
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=D1=87=D1=82, 10 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:0=
5 Mattijs Korpershoek <mkorpershoek@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Hi Svyatoslav.
>
> On Thu, Dec 10, 2026 at 17:19, Svyatoslav Ryhel <clamor95@gmail.com> wrot=
e:
>
> > From: Ion Agorria <ion@agorria.com>
> >
> > This allows boards to intercept fastboot flash/erase and modify/change
> > behavior according to board specifics like AES encryption or RSA signin=
g.
> > Add board_fastboot_get_part_info to provide info as fastboot tool queri=
es
> > during flash/erase.
> >
> > Signed-off-by: Ion Agorria <ion@agorria.com>
> > Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
> > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > ---
> > Changes in v2:
> > - rebased on uboot/next
> > - switched returns to -ENOTSUPP (asked by Mattijs Korpershoek)
> > - added more documentation and function descriptions
> >
> > Changes in v3:
> > - removed FASTBOOT_FLASH config checks
> > - added info about "userdata" and "metadata" skips
> > - added __maybe_unused attributes
> > - all tegra related patches dropped (picked via Tegra tree)
>
> I'm really sorry, I just noticed that checkpatch.pl warns about
> ENOTSUPP. We should use EOPNOTSUPP instead.
>
> I can do the change when applying if that works for you.
>

Sure, go ahead. Thank you!

> Regards
> Mattijs
>
>
