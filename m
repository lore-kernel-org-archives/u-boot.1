Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D31606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 14:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=O2kBVwNx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RseJ041H
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3034360726;
	Thu, 31 Dec 2026 14:09:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8AZTk1yvsADe; Thu, 31 Dec 2026 14:09:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 81821606FF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798726189;
	b=iBnTFrqad8kqBE0XL2SJ3WlGldijh9JlrcUNohsNsdGu4fy+bipOJe60VFebDwb+vFS4
	 YieFJhV3Ako3HS75j6ci0id//SZ6WOKRQkpU1/fnWn+qBhiNiSf1Js3gE5Cf80igejM73
	 +zhVEdi2T29gNv0uuVWYVpa/cKfKw9smF1B0r2g9h/QznAiYR4zk0J+blNRWvY+flYF3k
	 a4vTQuonxjMDF1NGJ/TTsCPHdJNQZ6l1XmfA9cSKCrOOfkNp0+kAbL4GtTXhoYABCGvih
	 ZqEhtNf6RDVXl7wtXONvCgQdjeOnaURgKE9noopNPT41rXhhrn+N48r5Ljhqucp5dDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798726189;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=en1RIW8fXlo8wOvdOCyeJ1TsL+YZPu7XM3OT3dfmC9o=;
	b=BI/F+QQLD+5uLmTeKiTai3nz3a0yJSRi/J3ChdNw8Gm6bo6MdpXGJes1/MXCIpOV63TG
	 wY1n+S4P2R+CQ+MeOV3//rf1hpFm+wTGa3dz9AiJaaX/WCC987h3U4alN/2t1/66ygzWd
	 CqP2ZU3G/Dj+akEcdBwemTkAXZlJIWFo7fIHG/aj8SL3dDFVorjtg/g6Zj9DlnUlwxD1O
	 QPQzYILV6mQSlTLOvQtRAUXiJpDXg/c3UXYnEKUORv6zdgNzX4iSkS558+8a5q8IMcct5
	 NnccRXSoE/uwhgiiVEAavHGDoak+8TMrC/HtDo82IDVSydxljPUpMSNTCmbE9xZPyTg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798726189;
	bh=en1RIW8fXlo8wOvdOCyeJ1TsL+YZPu7XM3OT3dfmC9o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=O2kBVwNxJEMGUbU+XJa1aDZ1RpE7c8uJOVagDYCnRmdoAhDrxXjag0Qq4rH0r6YK9
	 04U2L+tT7vSQ6q7vNPA5PKfZpVspDRvO/1CkkEfySjymN0xVUeZR78gf8eqTt5Wu4f
	 j5axMH8+gjPMIU1789zJPYJTFdg8mm/64idb22RjqdcS2rxl9CzbXjhpOEX8nPMALr
	 ptelIGa/rIoEgKvOgaqaWx3wsZ+jRDW1t+hs9Po/azI/kqmkLeMxmsGfUBj2Zxn+NC
	 /3f6KhCSc5SwQEteu3qUSOLq6YD+Pgc9lC4G4HByOQoJPhloKJ7F/tpho9TrE7ynfk
	 qCe/K+0PYMevA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 81821606FF;
	Thu, 31 Dec 2026 14:09:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 20BAB3C4
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:09:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 05D32405B8
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:09:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B8Kux79D4QnQ for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 14:09:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EF6F7405B1
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::22c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22c; helo=mail-lj1-x22c.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=RseJ041H
Received: from mail-lj1-x22c.google.com (mail-lj1-x22c.google.com
 [IPv6:2a00:1450:4864:20::22c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EF6F7405B1
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:09:46 +0000 (UTC)
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-3bec8902627so78684821fa.1
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 06:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798726184; x=1799330984;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=en1RIW8fXlo8wOvdOCyeJ1TsL+YZPu7XM3OT3dfmC9o=;
 b=RseJ041HrjgfOQLRzr/BOjBUOAVxEJ4fP5eb2420Aoi/8G1FinOIHgtEKWspkzxHJa
 Dszt4gaJdnldUoWPzH9pURw8XknMYdxDBhERzzeGHzAGRo6kTiS5WLeuoZHx5gNVYmCU
 m/g29YBlehhG4IuFph+FVrgFZoFV99ZmYmcATmaXGuX09Gi5BQk37JZOjNwAF34TDKao
 nDCUNnPeJnH9t0xrvuXln7fTSiPizyQVS2ud4aQFIe3E+aNFZ8a4to+AkiMeE3fNXLfO
 Wux76pSoP1ToqEbZ7y2KoB/YX8hIBTJyfshRr0o20+LF6qFcxm77Sqh/K+P5G3bE/M3x
 1DiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798726184; x=1799330984;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=en1RIW8fXlo8wOvdOCyeJ1TsL+YZPu7XM3OT3dfmC9o=;
 b=gn2Ex3vGmVn3i63dN1wLFVLnj8OCHxjv0KW3cWKPwS9VGDjrYitG9yRpLhmZo+CHiy
 mJfnP72vL8NND6K7jHeh5W0FcKUiGr1fImfQYluyDAdUgoVDlwZSw5C9cAvSp2MHNneH
 8hoLf0fmXG2GBHgsl3pRIm4r29Lt3DPJAU+czHrgR3v/8E/KewJuTglT69qfkXj9bTWA
 iATgZiTi+P86TIIJvr6Ao4Qc+r2uGddJ8geMQAP7ohF9Y/7FsAv7ttocHOj6w/u5uctJ
 Qu3cVP/MelZvGjyPfhpPpBkj4pB2GNtneyUNSpau1i8nF+a4RNIstWgljqPflF5VpPN0
 Dnew==
X-Gm-Message-State: AB4q+uE1YJViZbedjDJta77ugm4tyk2LSIc6y0mqIp6sy3vJ34cU5Gt+
 iNRMebkAFWSoVRdfzWxBj4Pb3CcyVSsF7YSb1jvTIMhtfCFsZiMFKKQB9RW6egFr1fBt30reRS8
 pmV18Jpqdfw463HEx/1oAlaBrHjK4T4g=
X-Gm-Gg: AZFdTZeKDKXTsIOcUIfLywBkQfN3u0uaFrDK0veHG0xrL6qghd5qpamcktFArOpLbWr
 aa0vHKp3njZOWZO6nARVE1n7TEpNvKfmY68y+VL4A7BCNn0vTxsiPA3Kz2Tl9gu+Tj62XBrgnuk
 3o0nviB3M59WXtAyetFAZ08w7B5SbqGx6gTBPveoXXnPYTABbOhugBJwIjwlJQkDEiOv0t/O7wU
 WbjapWf669GVvC3LtlDqBbpbrmEXePrqWGbb7UUNkzWBEEzckrscU9SwyZZPm7CmigpeHek/SXC
 m4W8sH/3RUZLsIYeVpGuDAc4pA4ZflSNNGWLXku1GFQLIMMf6azouzBpCGaSWRtKh4SO8I/y3hT
 2eGNlWcuwjiDDiOMjmrrEgHf2vEszZkwC4jriiiylE79pFMumF/5M0yk/bU+N8RnlYEkYpdHlvw
 22bjx7qtsY6o1+67bMy5/znUBdDTVam/dTFMKNjayYPWRFlNhyhBy2Kf8j0qs54ySXuQ4M
X-Received: by 2002:a05:6512:1316:b0:5c5:e800:6c57 with SMTP id
 2adb3069b0e04-5c5e80216c7mr3455339e87.67.1798726184095; Thu, 31 Dec 2026
 06:09:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229201219.465980-1-dario.binacchi@amarulasolutions.com>
 <20261229201219.465980-2-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261229201219.465980-2-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 31 Dec 2026 11:09:32 -0300
X-Gm-Features: Aa3M54puKrszRemCKTEY7g9H89rD4iiUgeW7ZIEiTT8FUERD-HBl4AnzbbyFuCM
Message-ID: <CAOMZO5BBSXggWFSHh3TY9_uZ=5f-giQ_6jLUZX3naWE-Ej5-4A@mail.gmail.com>
Subject: Re: [PATCH v5 1/3] phy: dphy: add support to calculate the timing
 based on hs_clk_rate
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, simon.holesch@bshg.com, 
 michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
 Marco Felsch <m.felsch@pengutronix.de>, Vinod Koul <vkoul@kernel.org>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 5:12=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> From: Michael Trimarchi <michael@amarulasolutions.com>
>
> Upstream Linux commit 22168675bae7.
>
> For MIPI-CSI sender use-case it is common to specify the allowed
> link-frequencies which should be used for the MIPI link and is
> half the hs-clock rate.
>
> This commit adds a helper to calculate the D-PHY timing based on the
> hs-clock rate so we don't need to calculate the timings within the
> driver.
>
> Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
> Acked-by: Vinod Koul <vkoul@kernel.org>
> Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
> Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

Reviewed-by: Fabio Estevam <festevam@gmail.com>
