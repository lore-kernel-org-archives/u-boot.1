Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B1B606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 22:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZxJubWxE;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=T5iXstIG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 000E280BE7;
	Mon, 21 Dec 2026 22:41:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rdBR053xEmYl; Mon, 21 Dec 2026 22:41:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F0A8E80A83
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797892868;
	b=IrF87zI2FqskHCshA9zlL8G1KdX6xIeWjtjUkoxFjKlpFoWJ6L9xC+NYO6UBlQ7LJcK4
	 QmEPtUsCD6ojUePKpvzE/+tRtq0dOyXstpwyBcIy25fCC2KknaGfSD+NfSUaqDSWb8dFB
	 1Ml2xucO1ZnNtrkIXYuo6J/Jg1/5UCVL/JhJ69YpIAMSATn/S7NstfFnYB+VhTV3vKk/8
	 jpaZs0JtnBlfB7BnH6JLGHUTV26xSd1gkCrKTlQ62mA55i0f6B6fF5BlbD1vUM/vvQjy/
	 QyoxpUm5Kol/x5jpXkZ/ZM9VAUB5DFJi7Ork9E2JjVXvn57lCLU3NTe1ISHeRt3NwnQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797892868;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=8Abg7F4mIbnmwJOxLjMZ0g70KDWKSpG2SWOtlSaXilc=;
	b=bVtPTZG4evlb5kPNYobHGOhEMkvV2ub6kUF3ujFje3S1k3Z7g3+BvhinQm/Duri1WxJf
	 AYXvlQgRcptcttZqII/yGWxPMuEBtPuBd4VY8uqWdl6jDqSE9ZUVENDdgsUcyY1Jb+WEB
	 bVZbKrg58lqq/wYdprfyFbwNmcYe3tFhY4oPSpVBwQ/JfPx1qYKRraxxYMLC6Nod6xwfr
	 3JmB7DIXgvN2e8++PiPIleBA15cuKwkqV0rp9pKj2UWW2mUcHKWqjP4yO34QOprj6NWbC
	 h4nzfzmGadZwCfJHlTQnusGT/kfgdn07rzkbuGBWGm/BhUYDqa9vSabddsk21yfeQFw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797892868;
	bh=8Abg7F4mIbnmwJOxLjMZ0g70KDWKSpG2SWOtlSaXilc=;
	h=Date:From:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ZxJubWxEPqSw1RcWfLyIqJFsiI80J76CSRgdft0C1OIoo2BAFZBYOva/vMCxRxVRO
	 8yD7kq6MHGDrjRboUqHFjNUTOC20dWb4Putk/dlPbi5JEj9QotAhb7VfLy0Oi9s8Hy
	 6ZGoiJ5K8CE9Hx5ODvg+4DapfSEtk6/DbOVaz9u7fx5xv21Q19GC9DwE73atpL+0nl
	 CXJNLt1a6CEhRj5xGfs0ppQqIfshpdVWd73l6QJAUnsAa8JC97mz7ecDwbys91eWdq
	 HOn4gTy5N6qjOyJzbJ8aZZQE6v8xg1+aFZJpu+dDIeR5/o4IO6kHlckdd0XPEHiz1p
	 nEznAxtISUkXg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F0A8E80A83;
	Mon, 21 Dec 2026 22:41:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7639F2A8
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 22:41:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 682A06063E
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 22:41:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EwhVNa8iA0Pa for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 22:41:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6E139605EA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=T5iXstIG
Received: from mail-oo1-xc29.google.com (mail-oo1-xc29.google.com
 [IPv6:2607:f8b0:4864:20::c29])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6E139605EA
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 22:41:02 +0000 (UTC)
Received: by mail-oo1-xc29.google.com with SMTP id
 006d021491bc7-71dfc4c7511so492037eaf.0
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797892862; x=1798497662;
 darn=lists.u-boot-project.org; 
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8Abg7F4mIbnmwJOxLjMZ0g70KDWKSpG2SWOtlSaXilc=;
 b=T5iXstIGuA091rzwubzO4P5dc9jGX9Yi+usW1aUlcomcXVyzmkqwwDH0tt2ScUD4LB
 UJ/Cswpnr5EGNeHKVc1Qu4S5bFoF42NvW4VkwmFIvrRoa6fPYMRZ7kpmAfR0oPrQPMJk
 jSMxVsMFS1xfUJ0UoMgVCWP1jqF+ZH7ZfA2gY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797892862; x=1798497662;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8Abg7F4mIbnmwJOxLjMZ0g70KDWKSpG2SWOtlSaXilc=;
 b=LusSYrNH/TFrcSQ84+ngzcv1kIcb7bQHQP8ZTia4OYCz2fjzqgODyVCqaH8PewiTOQ
 2Sc0aLnhwLb6t8zDi32Yu0WmUlp1GanhaXYsxPph/PYDR5+58FR1MBQPPjkOFYhqHzDX
 Ix7DEr2SGBINnspDTFHZWlmWQPpsa2HXvavFET/K01253GmaFAaN7A0yLc7jIZWymORQ
 a1YHzf1JzO+j0XdGSvZ8aeDYA+2FWVDy8EssKIhvFHjTJQ5W7Z2FhNeCy59fNcVAgcpO
 sJZGrGvE6yUSnCQYVWVf39L5JZtjCMuI4nEp7EYEPNTLqTuoqmnBxsf5euOT3544+5J1
 Prfw==
X-Gm-Message-State: AB4q+uGBPXOAR2MGkVnYuKSYjVgyWX364KN7avXcj4e8qifrJTkHv7wP
 vVEvbebPaEZczjh67XfYY2Vw8xN7PUYR0IOMJq7TUIGjKaqHuwHgL7xc5+0cTRFCRVfUXUBtNfA
 X8nPoU38M4A==
X-Gm-Gg: AZFdTZeJ29N4DLyDtRznFGKOQ3pXxkeuA2C5ov4twwNUOJC0o3Qi/59SZtp5hfvltKx
 n7XaHoJtjxxcON+W3WrrDnV7TikczpXLtmm+TJSk8PDyudrY35xJMDZxhALuGpfg5alvwFLxQuU
 A546NRwiF494aIyXyiMzSBlCZ8iZ+nfidr7tEpZLvEmnQY8O3OoULab+F2eL+7CKLqVP3xOlZxX
 XN5Umc8ITZK1kp2lF0B3AnxDMqBmpV0NWHqRZ7KcIr+0lAH095oEUvNbjwUChxE0QQyrJfjx7yp
 UsTIPWWg7ATC5lyKk3r2hRjVeGk+msPdwu0K45l56/eTgc7BrErOKB/ppacfpm2wW56fn4LB6bs
 Crr7nbPkr3DwKpCYnHmB25qxfXePvkk8gO7RgLlJeZrggcmWttxFABavI1YLBCybIfWD70KlbJQ
 fokobsFuKTD3J3SWCtPL+MKw2UEzbALYfbmcKkI42PXz3aBJXbzQxCDTGynYML5rWYVgpCy/qda
 GXncCrnQvpCp1UY47fcz/MWxYhv/8UFsTaCbvtQK9veN82eLdo+HUpF7foMXKht7ldvmdWe2y4q
 uLc028ayrfe/OhQdLQLfqK2duNBfvZeZTYEUJ9gVi/6gx5/Jv30k2s2rj7HFFv95TBP7XxOVoCB
 Oxuz4DTSqHl78rKNlYqSy3gogHku5CMNqFh/VeX6HuJLZdbovTwD8mi13/YZKji6BOa7fwroYj9
 /dU8tOTBYAvAWEucAMW5Pj8yT1REYUDEVktA5CswbInxVsaT0zjUSC
X-Received: by 2002:a05:6820:1621:b0:736:e7f6:8d14 with SMTP id
 006d021491bc7-73963aa2214mr1050661eaf.9.1797892861793; 
 Mon, 21 Dec 2026 14:41:01 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-513118217e4sm7548872fac.5.2026.12.21.14.41.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 14:41:01 -0800 (PST)
Date: Mon, 21 Dec 2026 16:40:58 -0600
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org
Cc: u-boot-custodians@lists.u-boot-project.org,
 u-boot-board-maintainers@lists.u-boot-project.org
Subject: [ANN] U-Boot v2027.01-rc5 released
Message-ID: <20261221224058.GA7757@bill-the-cat>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="WLvCwrctoyul2nyp"
Content-Disposition: inline
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--WLvCwrctoyul2nyp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hey all,

It's release day and the final rc for v2027.01 as well, and I have
tagged and pushed things out. The next branch will get updated shortly.
I want to highlight up front that our calendar meeting link has changed,
and so there's also a new meeting ID. After checking what Google
can/can't do for calendars, we're stuck with the problem of the meeting
itself changing every release, at least for the moment.

To repeat what I said in the last release email again, we are asking for
help on a code of conduct and also forming a Technical Steering
Committee. I appreciate the feedback we've gotten thus far on a code of
conduct and I suspect the next steps are figuring out how to answer the
harder questions about enforcement. As for the TSC, I'm hoping for more
feedback still. Please see the threads at:
Code of Conduct:
https://lore.kernel.org/u-boot/20261103172036.GS3309461@bill-the-cat/

Technical Steering Committee:
https://lore.kernel.org/u-boot/20261103172044.GT3309461@bill-the-cat/

My current plan is to repeat this, again, with v2027.01 and then by the
time of v2027.04-rc1 (so end of January) at least say what the plan *is*
for both of these.

We're continuing with a community meeting following the release and the
calendar link is
https://calendar.google.com/calendar/event?action=3DTEMPLATE&tmeid=3DN2pkN2=
c5dmE5MDU0aHBoMnZpM2phZXE2ZDRfMjAyNjEyMjJUMTUwMDAwWiB0b20ucmluaUBrb25zdWxrb=
y5jb20&tmsrc=3Dtom.rini%40konsulko.com&scp=3DALL
The meeting details itself are:
December 22nd, 2026. 9am (GMT -06:00)

Video call link: https://meet.google.com/xho-bpxe-juc
Or dial: (US) +1 570-691-0045??? PIN: 192 298 183#
More phone numbers: https://tel.meet/xho-bpxe-juc?pin=3D7051559964045

In terms of a rough changelog:
- Platform updates for SpacemiT K1
- Fixes in our EFI Loader, Networking, DFU, USB and MMC subsystems /
  drivers.
- A few mailmap / similar updates.
- Build fix for using modern OpenSSL (and similar) libraries.

With that, I am hoping for virtually no more changes and a release on
04 January 2027.

Thanks all!

--=20
Tom

--WLvCwrctoyul2nyp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaymq+gAKCRAr4qD1Cr/k
Cu4FAQCLiutA/OFuTDHet07JPWHX6uX/DTeXPAwNCxGjxdL0vQD+PmCrRiry1m31
zwda1DjbYk6rhZLWdvtHNtCQkXumJwc=
=Pa5W
-----END PGP SIGNATURE-----

--WLvCwrctoyul2nyp--
