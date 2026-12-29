Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C51606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 18:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eCYZLi5l;
	dkim=pass (2048-bit key, unprotected) header.d=ossystems.tech header.i=@ossystems.tech header.a=rsa-sha256 header.s=google header.b=2bT+q5wP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F35C640305;
	Tue, 29 Dec 2026 18:21:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vWdrliaHYvnf; Tue, 29 Dec 2026 18:21:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 922D240308
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798568504;
	b=fqOag7PxpelU10QDTI9puK7zED+B6QF4lvSDQA7CmovYGkz3VWCgGGOG6pLaxxx169EI
	 SvrbXQtn+sgWNPYvCeUdx9iZ6lTHKGvx301+mkof2GOMVZtmgK6AP2VGexhlXqSrUTkt2
	 RQ9IfkzPESyHfCnhJy/JhwOMsOHGbA4u8zvjlVL2WY69XIIbcSHt1a/IpN+TT7gJ7/l4z
	 LwDdbZ9OHAZ4py8do/hwXxXTP7li+3zsKUZ9wr+I+REb/ZnqRMDNx4wwd+bqlmyQ7m6R7
	 tPjKt462E5Tm2j+EC3r1eZFUuV6oGzUN/s3I5TXR4hJ0uP2H9d6gp+KyYplHTde+jZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798568504;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Received:X-Received:Received:Received:From:
	 In-Reply-To:References:MIME-Version:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=gMYGFjOeiA9lnUwA2LP1pDsW8P0Q6IWBPG5/Im0WsPQ=;
	b=Baej1bGCxhxZfGus6Ue+0nrZhTQjlhAOPV7FqNAvLX3KvkIwhuVPbMx8oXJ4HEneELFX
	 KhNH2BFhJlP2K2wgdK09P/KX8YFMWtFvD8gElouBPgonO0aSdq8gyOKoX9JmAWCSoVYUv
	 seE70Jn2ZC6E3aX2gAgcDKKZbEDgX2YY2IkgEqRoxsONAKpV31vCzwpUYxO6SNL332jwS
	 evlusgcC7zwKqu7TVy3DPfGF/VPPT7CNL+pk68BCBKopNRlrl3SXIxwqrBGyvgS5pAT2X
	 QvHLfopwVIJz3bLXORXbotObwUBxKY0Z/QujC6b8MYJDyktLd//Y21Wku7Dtq+watcQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798568504;
	bh=gMYGFjOeiA9lnUwA2LP1pDsW8P0Q6IWBPG5/Im0WsPQ=;
	h=From:In-Reply-To:References:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eCYZLi5lkSKwtbC3BqzNNG9kkwqm5ON3057EBlqBemSUdL8GEJOKACa1S/28KEhBY
	 aflucoFfi7RrUlEqyuhQ+uz0vh+tFOb935pU8L3ZuJdbpVCzmV0IqFDrNojHuo9rEu
	 GCCLqYuSXtbIbRxo+92CqGEscpqTADfZk7cSZ2f1AS+q9mPymLukHhDXhI7RVX2WQe
	 rEp8FShu0O/Wg7ooz8X4hWBfh2dGhNUSjLAvDjEcVzbcPbcFL2jqn8UFhUc83N4nVz
	 dqzaOBw6T1VWZgHi0kDzL8Yy4hj616+RWMiJhwl1K7EMnr12CJ45MsjtbHdglIDnq9
	 wdB+2Sj8H7lgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 922D240308;
	Tue, 29 Dec 2026 18:21:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7304943
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:35:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 64D656081D
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:35:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eF1mPPZ_zb4N for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 17:35:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D9692607FE
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::72c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::72c; helo=mail-qk1-x72c.google.com;
 envelope-from=otavio.salvador@ossystems.tech; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ossystems.tech
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=ossystems.tech header.i=@ossystems.tech
 header.a=rsa-sha256 header.s=google header.b=2bT+q5wP
Received: from mail-qk1-x72c.google.com (mail-qk1-x72c.google.com
 [IPv6:2607:f8b0:4864:20::72c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D9692607FE
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:35:12 +0000 (UTC)
Received: by mail-qk1-x72c.google.com with SMTP id
 af79cd13be357-95284f2cf2aso650558385a.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 09:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ossystems.tech; s=google; t=1798565711; x=1799170511;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gMYGFjOeiA9lnUwA2LP1pDsW8P0Q6IWBPG5/Im0WsPQ=;
 b=2bT+q5wPnhS1rQas+hGkHK2aALRDUZuhCqqI0tFSvgVqIorZEzIiJ/tLydXvhduVad
 y22833yKGhvAlBSLWdPy67/U+T11apUUwJxg50BVYiw2g0TAyks72FNki/vCh0qpaekR
 rMYA+/itUP6SLf/Wu6xu9gnfb9B2wYqWViFlNuyyRrT8EyeCowZaqiNS6cnLIQ9qo4Gx
 x1OJ5d8PrXWw/za49AyxUZ69+BMa9Qi4njizbldPNylNeQZT0CMKjJbO9jjRTGxK6sFO
 cSCF5Ige/zq+dCAUbbg8z5QzT1Eyd7/XR7JFpfSr1u2XwThOA+7xGxsd4mUc/CZ62YXX
 HDzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798565711; x=1799170511;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gMYGFjOeiA9lnUwA2LP1pDsW8P0Q6IWBPG5/Im0WsPQ=;
 b=b+rmt8nV10pMIxWWepj7UMH9yWTNPDsysbMYEWuGkx89pax85Jvxj7UEWDqm0TcSq3
 mJFW1Bqup4OGdEnP6P3/zdIC47VgDYt9AhBRTyg6QU9/sLefilLIpJviAqJSTAWR9I+7
 fZEtLEjI3TxEns336eSqohtavMNFVxrONwk4fnt04NY/nPDX+5jKsiLyWEOISkUrsXgQ
 ZKARbhXdCtNn+FN+sPL3u+aQDZ4DvrRcMFuuhosObEIa6s5iEWr4CwiSNjg9QjWBFePE
 hfRkPtr/ZI8HZ0szuPzO/odyIKhtsQjOOqF7f2qtRglRAX3keHacPy8eyhUc5N8kxzW/
 DkDg==
X-Gm-Message-State: AB4q+uH9Nlb563yv5Sb8aS7hwVKXh+BZBDf1sWscMBWxW6Y5kCtoy+d+
 JFHTgktas/G1uy8/5FQq+/Mp/wTuXX4ZcdV1Rzs1aKSgoi2Zgos4V1cQMtl2Cm1laGsi226bTYv
 Wc/E+nLjTKA==
X-Gm-Gg: AZFdTZe/HSNda0zQ3J6bOiweHLVXcDVPDrrgd426P08wc6nzl6oKRDrKYRITFNK1HQ0
 7NAo0WKfQTH0dbbkffJ5Y+yM5tiGc2zYBZ9pO0YTiQtgLMWydCxlsAdyESSWlqbLLcdzUsbEhVv
 BDZT56JrerNNPBtwP198tkjBZ8WvtXOnlsWdYCXMwThNyo60zWnEShbjF1ETHQkXiAFgTlGBa/2
 EPWCAAFHGRBcUQMUMkivUiG86CeKNvMZIvBjvoKinBylyQhEIJVOZ6NzeacIXaSEwRbCUxXIhz5
 4mUXRbjwgEOvxdl5AyPoILknZyFB/Ks7qqc5ta+zqOY48I5lgsuD8nJohfN7hFYBAYRH79c6Nuq
 s8hIbf/kDy+eziiKgCwJ/IQirLeCeejW3VtO4J+N0O7xE8T9eipQ/6ZFgFLWjzY6LbNkKF3XHLD
 6Otfs3MZPSB3GZY9zBMZd6Q/VW0KogjxiSPM+FfrBQzEjO+Qr6g71zNA5rk/50vfMnxNWkAiYBS
 AM3fti9B+t1n7xmTD4baW/Lg3APVf0GjGQekCaZxl5BUu5WMdVVDv1D1UbQD+pL+KxbsT4edTww
 A83Z3aoFIe45udlVgeAklt9L64hpY83UMz/ufDiLBKk4eC7tbkWS7W/6nDcqFFw7+keCKCLMqzU
 pestC2woWtm8iYHHCBy2WwiZCdpda5l5591io6i9AKC2DjgOp
X-Received: by 2002:a05:620a:28ce:b0:93f:1d5:9973 with SMTP id
 af79cd13be357-9562d088712mr4101725285a.73.1798565711097; 
 Tue, 29 Dec 2026 09:35:11 -0800 (PST)
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com.
 [209.85.219.47]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dfee9c40sm2416190085a.34.2026.12.29.09.35.10
 for <u-boot@lists.u-boot-project.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 09:35:10 -0800 (PST)
Received: by mail-qv1-f47.google.com with SMTP id
 6a1803df08f44-9264e17585dso57471586d6.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 09:35:10 -0800 (PST)
X-Received: by 2002:a05:6214:3286:b0:926:57d9:261d with SMTP id
 6a1803df08f44-92657d92642mr325299086d6.52.1798565710200; Tue, 29 Dec 2026
 09:35:10 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 29 Dec 2026 12:35:07 -0500
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 29 Dec 2026 12:35:07 -0500
From: Otavio Salvador <otavio.salvador@ossystems.tech>
In-Reply-To: <CAOMZO5AyOx5sVKEnr5xzu3=xP78mnHn0yARDpjjUq+hnkS+Fgw@mail.gmail.com>
References: <CAOMZO5AyOx5sVKEnr5xzu3=xP78mnHn0yARDpjjUq+hnkS+Fgw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 12:35:07 -0500
X-Gmail-Original-Message-ID: <CAP9ODKpAqZSWAzZWKrsKf_-fTdqrhtcpLwiec1pK78YsEr8xTw@mail.gmail.com>
X-Gm-Features: Aa3M54or8ZVal4j7tQvUwNa4gY5Lh7f66mD09-hg3mqgX-NrQpnZ9XbOy9z-H14
Message-ID: <CAP9ODKpAqZSWAzZWKrsKf_-fTdqrhtcpLwiec1pK78YsEr8xTw@mail.gmail.com>
Subject: Re: [PATCH] crypto/fsl: do not use CAAM Job Ring 0 on i.MX6 and i.MX7
To: festevam@gmail.com
Cc: u-boot@lists.u-boot-project.org, trini@konsulko.com, hs@nabladev.com, 
 sbabic@nabladev.com, uboot-imx@nxp.com
Content-Type: multipart/alternative; boundary="00000000000043058b0663c93600"
X-Mailman-Approved-At: Tue, 29 Dec 2026 18:21:43 +0000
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000043058b0663c93600
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Fabio,

> Can you reproduce the CAAM failure on the current mainline U-Boot, and
> does this patch fix it?

No. I did not reproduce the failure, and the patch was not tested on a
board. I worked from the user report in issue #56, and I do not have
hardware to run this test. I should have said that in the patch, sorry.

> Can you confirm whether the Error in SEC deq failure in the commit
> message was reproduced on the current mainline?

It was not. That log is from your commit 45651a3d6910, on i.MX7. The
issue shows a data abort, so I cannot confirm that both have the same
cause.

next also has 09c456212f62 ("crypto: fsl: invalidate the output ring
before each read") and bff5be193e71 ("crypto: fsl: drop the results of
abandoned jobs"). They fix other causes of the same dequeue error, so a
test should compare main, next, and next with this patch.

> With this patch, the descriptor goes through JR1 while jobdesc.c still
> allocates and configures secure memory through JR0.

You are right, this is a problem in the patch. The partition is allocated
through JR0 and accepts only the master ID of the ROM configuration.
Nothing makes sure that JR1 has the same one. Moving the partition to JR1
is not safe either, because the ROM must be able to open the blob.

For v2, I have a patch that runs the full dek_blob operation on JR0 and
then goes back to the other ring. I cannot verify that the blob works for
encrypted boot without a HAB-closed board.

The i.MX7 boards that include imx7s-u-boot.dtsi already have this
mismatch today, because JR0 is disabled there.

> Finally, which board was tested with the non-DM path, and is there a
> known board or SPL configuration that requires the JR0 fallback?

None for both. All the i.MX6 and i.MX7 defconfigs with IMX_HAB use DM, in
SPL too when they have it, so v2 drops the non-DM change. They also have
JR1 enabled. I kept the fallback only because the driver has no valid
ring without it.

Please hold this patch until someone can test it. warp7 enables HAB and
still uses JR0, so it could show the failure on i.MX7. Could you, or
someone with an i.MX6 board, run the test? I have the v2 patches and a
step-by-step test procedure ready to send.

Regards,
Otavio

On Tue, Dec 29, 2026 11:58 AM, Fabio Estevam <festevam@gmail.com> wrote:

> Hi Otavio,
>
> On Fri, Dec 18, 2026 at 10:29=E2=80=AFPM Otavio Salvador
> <otavio.salvador@ossystems.tech> wrote:
> >
> > On i.MX6 and i.MX7, the boot ROM uses CAAM Job Ring 0. The HAB API
> > functions that U-Boot calls (for example, hab_auth_img) run in the ROM
> > and use this Job Ring again. U-Boot also uses Job Ring 0, so the ROM
> > and U-Boot change the same ring. After a HAB call, CAAM operations in
> > U-Boot fail, for example the hash verification of a FIT image:
> >
> >   Verifying Hash Integrity ... sha256Error in SEC deq
> >   CAAM was not setup properly or it is faulty error!
> >
> > Commit 45651a3d6910 ("imx7: Disable CAAM Job Ring 0") fixed this for
> > i.MX7 in imx7s-u-boot.dtsi, as a temporary solution. i.MX6 has the
> > same problem. A device tree fix must go in each board -u-boot.dtsi
> > that does not include the SoC -u-boot.dtsi, and it does not fix boards
> > that are not in the U-Boot tree.
> >
> > When CONFIG_IMX_HAB is enabled on i.MX6 and i.MX7, make the driver skip
> > Job Ring 0 and use the next enabled Job Ring. If the device tree
> > enables no other Job Ring, keep Job Ring 0 as before. Without driver
> > model, use Job Ring 1. The ROM can then use Job Ring 0 and the HAB
> > functions continue to operate, for example to verify signatures on a
> > device with HAB open. Configurations without HAB do not change.
> >
> > Link: https://github.com/Freescale/u-boot-fslc/issues/56
>
> Can you reproduce the CAAM failure on the current mainline U-Boot, and
> does this patch fix it?
>
> Issue #56 was reported on an i.MX6UL running u-boot-fslc 2023.04. The
> log shows a data abort during SHA-256 hashing after hab_auth_img on a
> HAB-open device.
>
> Can you confirm whether the Error in SEC deq failure in the commit
> message was reproduced on the current mainline?
>
> Before applying this, I'd like to see a console log from the same
> board, defconfig, device tree, and signed image on a named mainline
> revision, with and without the patch. Running hab_auth_img followed by
> CAAM-backed SHA-256 or FIT verification should show whether the
> failure still occurs and whether switching rings fixes it. If you
> reproduced it on a different board or with a different sequence,
> please include that reproducer and the before-and-after results in the
> commit message.
>
> I=E2=80=99d also like to see dek_blob tested on a HAB-closed i.MX6 board =
that
> switches from JR0 to JR1. For example, imx6dl_mamoj_defconfig enables
> the command and has both rings enabled. With this patch, the
> descriptor goes through JR1 while jobdesc.c still allocates and
> configures secure memory through JR0. Can you verify that the command
> succeeds and that the generated blob works for encrypted boot?
>
> Finally, which board was tested with the non-DM path, and is there a
> known board or SPL configuration that requires the JR0 fallback?
>
> Regards,
>
> Fabio Estevam
>

--00000000000043058b0663c93600
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi Fabio,<br><br>&gt; Can you reproduce the C=
AAM failure on the current mainline U-Boot, and<br>&gt; does this patch fix=
 it?<br><br>No. I did not reproduce the failure, and the patch was not test=
ed on a<br>board. I worked from the user report in issue #56, and I do not =
have<br>hardware to run this test. I should have said that in the patch, so=
rry.<br><br>&gt; Can you confirm whether the Error in SEC deq failure in th=
e commit<br>&gt; message was reproduced on the current mainline?<br><br>It =
was not. That log is from your commit 45651a3d6910, on i.MX7. The<br>issue =
shows a data abort, so I cannot confirm that both have the same<br>cause.<b=
r><br>next also has 09c456212f62 (&quot;crypto: fsl: invalidate the output =
ring<br>before each read&quot;) and bff5be193e71 (&quot;crypto: fsl: drop t=
he results of<br>abandoned jobs&quot;). They fix other causes of the same d=
equeue error, so a<br>test should compare main, next, and next with this pa=
tch.<br><br>&gt; With this patch, the descriptor goes through JR1 while job=
desc.c still<br>&gt; allocates and configures secure memory through JR0.<br=
><br>You are right, this is a problem in the patch. The partition is alloca=
ted<br>through JR0 and accepts only the master ID of the ROM configuration.=
<br>Nothing makes sure that JR1 has the same one. Moving the partition to J=
R1<br>is not safe either, because the ROM must be able to open the blob.<br=
><br>For v2, I have a patch that runs the full dek_blob operation on JR0 an=
d<br>then goes back to the other ring. I cannot verify that the blob works =
for<br>encrypted boot without a HAB-closed board.<br><br>The i.MX7 boards t=
hat include imx7s-u-boot.dtsi already have this<br>mismatch today, because =
JR0 is disabled there.<br><br>&gt; Finally, which board was tested with the=
 non-DM path, and is there a<br>&gt; known board or SPL configuration that =
requires the JR0 fallback?<br><br>None for both. All the i.MX6 and i.MX7 de=
fconfigs with IMX_HAB use DM, in<br>SPL too when they have it, so v2 drops =
the non-DM change. They also have<br>JR1 enabled. I kept the fallback only =
because the driver has no valid<br>ring without it.<br><br>Please hold this=
 patch until someone can test it. warp7 enables HAB and<br>still uses JR0, =
so it could show the failure on i.MX7. Could you, or<br>someone with an i.M=
X6 board, run the test? I have the v2 patches and a<br>step-by-step test pr=
ocedure ready to send.<br><br>Regards,<br>Otavio</div></body></html><br><di=
v class=3D"gmail_extra"><div>On Tue, Dec 29, 2026 11:58 AM, Fabio Estevam &=
lt;<a href=3D"mailto:festevam@gmail.com">festevam@gmail.com</a>&gt; wrote:<=
br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left=
:1px #ccc solid;padding-left:1ex">Hi Otavio,<br>
<br>
On Fri, Dec 18, 2026 at 10:29=E2=80=AFPM Otavio Salvador<br>
&lt;otavio.salvador@ossystems.tec<wbr>h&gt; wrote:<br>
&gt;<br>
&gt; On i.MX6 and i.MX7, the boot ROM uses CAAM Job Ring 0. The HAB API<br>
&gt; functions that U-Boot calls (for example, hab_auth_img) run in the ROM=
<br>
&gt; and use this Job Ring again. U-Boot also uses Job Ring 0, so the ROM<b=
r>
&gt; and U-Boot change the same ring. After a HAB call, CAAM operations in<=
br>
&gt; U-Boot fail, for example the hash verification of a FIT image:<br>
&gt;<br>
&gt;=C2=A0 =C2=A0Verifying Hash Integrity ... sha256Error in SEC deq<br>
&gt;=C2=A0 =C2=A0CAAM was not setup properly or it is faulty error!<br>
&gt;<br>
&gt; Commit 45651a3d6910 (&quot;imx7: Disable CAAM Job Ring 0&quot;) fixed =
this for<br>
&gt; i.MX7 in imx7s-u-boot.dtsi, as a temporary solution. i.MX6 has the<br>
&gt; same problem. A device tree fix must go in each board -u-boot.dtsi<br>
&gt; that does not include the SoC -u-boot.dtsi, and it does not fix boards=
<br>
&gt; that are not in the U-Boot tree.<br>
&gt;<br>
&gt; When CONFIG_IMX_HAB is enabled on i.MX6 and i.MX7, make the driver ski=
p<br>
&gt; Job Ring 0 and use the next enabled Job Ring. If the device tree<br>
&gt; enables no other Job Ring, keep Job Ring 0 as before. Without driver<b=
r>
&gt; model, use Job Ring 1. The ROM can then use Job Ring 0 and the HAB<br>
&gt; functions continue to operate, for example to verify signatures on a<b=
r>
&gt; device with HAB open. Configurations without HAB do not change.<br>
&gt;<br>
&gt; Link: <a href=3D"https://github.com/Freescale/u-boot-fslc/issues/56" r=
el=3D"noreferrer" target=3D"_blank">https://github.com/Freescale/u<wbr>-boo=
t-fslc/issues/56</a><br>
<br>
Can you reproduce the CAAM failure on the current mainline U-Boot, and<br>
does this patch fix it?<br>
<br>
Issue #56 was reported on an i.MX6UL running u-boot-fslc 2023.04. The<br>
log shows a data abort during SHA-256 hashing after hab_auth_img on a<br>
HAB-open device.<br>
<br>
Can you confirm whether the Error in SEC deq failure in the commit<br>
message was reproduced on the current mainline?<br>
<br>
Before applying this, I&#39;d like to see a console log from the same<br>
board, defconfig, device tree, and signed image on a named mainline<br>
revision, with and without the patch. Running hab_auth_img followed by<br>
CAAM-backed SHA-256 or FIT verification should show whether the<br>
failure still occurs and whether switching rings fixes it. If you<br>
reproduced it on a different board or with a different sequence,<br>
please include that reproducer and the before-and-after results in the<br>
commit message.<br>
<br>
I=E2=80=99d also like to see dek_blob tested on a HAB-closed i.MX6 board th=
at<br>
switches from JR0 to JR1. For example, imx6dl_mamoj_defconfig enables<br>
the command and has both rings enabled. With this patch, the<br>
descriptor goes through JR1 while jobdesc.c still allocates and<br>
configures secure memory through JR0. Can you verify that the command<br>
succeeds and that the generated blob works for encrypted boot?<br>
<br>
Finally, which board was tested with the non-DM path, and is there a<br>
known board or SPL configuration that requires the JR0 fallback?<br>
<br>
Regards,<br>
<br>
Fabio Estevam<br>
</blockquote></div></div>

--00000000000043058b0663c93600--
