Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6B9606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 00:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Zeau7lAc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PTW/0cHW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BE80C40683;
	Mon, 14 Dec 2026 00:29:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PBBPFAaY6D-X; Mon, 14 Dec 2026 00:29:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A975640604
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797208187;
	b=LK3lOnNGfmAUpzLtkT6991lBYpbH6yEruweE9hihEvtT3KFRlosulEo7NKsBUvScFdmu
	 VPKkdcQMhSwuPOcuOhECdy4NVGxwTNYD/0g4UFaQ4i4iC9uxQH9RCQlu2s6QGCRRD+K7l
	 Ehj8ey85BSmvES6y7vZoi4psE3WjPSVUha54aUQ/tiF47gw2qBAYJHKoxrda4043Fiklq
	 Bz7+xL2mlvzIm64jUJ86cjtNzPH3px2sRmo4PqeMTPNww+yt0sk/9r/RaFqZZueICQOXE
	 uPNIPKrhjUeizzhJ30kyHYIEEglv53YcENxUxkkn2x37afRQ5Sr1gMQKOIlz2tmw50A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797208187;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Q9RoWZTXtnynTyeo4rx60iHwhk3ADs96zjEAlwjv6rg=;
	b=AGBJqpCSJnSwM4XEoyAXVewwiL+DHhSd3uq/5mG3l4MXpMncQQhsN8cGligS/R1iHycU
	 cFUYJIw2gunWGQps26Pq88xSRH3TwiEXSj//Y2C48hORk2ISuzeSyvs7dja1sePxMFj5B
	 vN32aAGBu//zXatAM17ANnrTQ9tkDizTd+OOKzXLgkiDmJ/B0LWK3x4OVx51AGiyG25vb
	 igToXnoA+B92NEBHDqryip+CDNl3Z8BhqqKBo28Qgyr0uwiQpIOxnyspVtcAZBUBrfGub
	 +2/8pLQnzXsThi9gh6+eRqJyDUc69sTICS6UAYoBz9DW25EO+YpDzhq4JTCvaBh3eWQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797208187;
	bh=Q9RoWZTXtnynTyeo4rx60iHwhk3ADs96zjEAlwjv6rg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Zeau7lAc+gmJP+nc9QXuVOA2OjF+/6H83w3wsl64WNPrNrzcA017PNYPKt9JITBPk
	 u+YG9vzNitbOGmDlO/7BKK+AdfKW8pkwTUdrRejyK5sVbNEaLVfC2eUqQ7Zai76/ZW
	 YOd0162GTXQNOxpHydx0qtgOZsxhmLd2fD7C/eogHP1mc6YA29dG5fQDP/xGYAllim
	 sfXNMu6S1oKkdadcTrlIMsFyln5StmBtP0zvG1AFYbNtIxKVmGvC/T5qtGqKcJBMV3
	 kbhRzwGRDEBPmDwW0LZRmGKYDLTgP+ANSyIY+lNm2outqyloZnv4YvmL4fdbDpc2NC
	 x5rPq0MT3jMcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A975640604;
	Mon, 14 Dec 2026 00:29:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 087BC372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 00:29:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 05F9A4008D
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 00:29:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NGpUz5lrvTGF for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 00:29:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F3AC740087
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32e; helo=mail-ot1-x32e.google.com;
 envelope-from=briansune@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=PTW/0cHW
Received: from mail-ot1-x32e.google.com (mail-ot1-x32e.google.com
 [IPv6:2607:f8b0:4864:20::32e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F3AC740087
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 00:29:44 +0000 (UTC)
Received: by mail-ot1-x32e.google.com with SMTP id
 46e09a7af769-85ac281604dso1578609a34.0
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 16:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797208183; x=1797812983;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Q9RoWZTXtnynTyeo4rx60iHwhk3ADs96zjEAlwjv6rg=;
 b=PTW/0cHWOiMEK9W/0kcNV7tmFALkI13Ysn2DN9p/g4ssYoJmxlbsKfdSticsyipJcI
 UxCFVj2+vAGBOS4HVSBg8AfTXRWJuXBPlwf7EKn93CA2cZwS3SrzE/lx4FYkqzm0xbRf
 RH2M8xR4TFGGWQbfpW4ScL3EpGd4YcSCZrCcKn5L8Z/YNJgYwZhUKQAnqW2qSH/4KeVb
 xHGebk6utsaBBtJnQc9BaEx6lLe9i+KsYMjDr61ZE+PhLLF4dI2Acn7qOlwRWhFt3sH/
 bGSlHwHRSjthXfJgM2GPSLyzGRdWj6xkCrocBhp6/0HHkFs5wMz+b0UJAEE+VvdoDgEB
 p+bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797208183; x=1797812983;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Q9RoWZTXtnynTyeo4rx60iHwhk3ADs96zjEAlwjv6rg=;
 b=EgQLRMtYbVI8zs7GTiDauE1jdX7uPvyLRN6i72GO7jljJtmJtwIvhfzUv4zGU2kaZk
 tdKlqe4fQ7ATC57y1lTGefTQB+0z04AEAgzYrTM0JeuTYojHuCCzyHbd93OaMkfT7Xgv
 jdHfm3BKUKsgytvZ0Yp4qSUSNFv49qHI+vDxq8cG7snf/w93ve3EHakvX4/1YCQOlMuG
 QlfVu6D/93GMD2+YUXyjPF3tD637OtdOLRl2YQp/82NUjvwHEq5wtG71m3my1KB7PsDw
 aEGPDW1cW36mXbsT4a8Jg9Em3Ikslj+IW20iH20fhDlmYQsSqTgi8NGffS6OXp4jd3xD
 3dtw==
X-Gm-Message-State: AB4q+uHy7U1C/ewMu2nZmSoZqsrzh5Gmmi3Su2ODd3kBwQtnlnBmdPKs
 45JSo7eLWjvtVKzEV6Lv1quapYX+GX8h8ygYkzqGLKVww67wM7AIoQ/O+ydg5dS+NzW+RwDXQUi
 zaqIp8dJB9XXuEChfdwAOb9XZLSG+YptrZLXYF2OChg==
X-Gm-Gg: AZFdTZcA+VEwbhWSDVqhgTHlnGa2zsw2QWbZCUFjoHk+sdR2hMAbm7SGG1xLQ6bPnFu
 WaE9b5AVl+vJQMjAqk4XO+EDZk+NMA2rovUFBhCspaaijCc83d/Tj3u0kmmMImdynVEJK9/xjqK
 HDw7yKt/Yv01v4JShcXt0y462qZ2xM2y8ucPs/FszBltIENb9tyELeqTsuKPKsi1/wwjDsHFhCB
 7ov1NNCS6XNSzONGBnlrTO19D4TWk4NIaFqFR8nrzy7LKSRt86Sfkplpl6oqHvccjzy0TgHlhhj
 yxv8apzi+nLDhDC/WvDomQc9IYz2/37DyFgxEV07zNPLE6ubUF762SiRdceJUKKRbnHm6ZXkwKl
 YEzaC7RoUxpfv7ILSBlbdYz/f0HuS9vDgtopoCA==
X-Received: by 2002:a05:6830:44a7:b0:862:c685:84b9 with SMTP id
 46e09a7af769-8647500547dmr5643109a34.10.1797208183528; Sun, 13 Dec 2026
 16:29:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206091627.3296-1-briansune@gmail.com>
 <99d79090-9e85-436b-baa3-a52d5efeb0b5@mailbox.org>
 <CAN7C2SDfKTv9H2H8sJPPYjpWtSACMcdX5yUsXYC+qVYGoCyY5g@mail.gmail.com>
 <CAN7C2SBEfoohUO64J-ABtnpUp=2kCiDeuG=vwNuO0WQiLK760w@mail.gmail.com>
 <ebed1c71-2c07-4994-b59b-eaf2f4a837f3@mailbox.org>
 <CAN7C2SDs23pPFAHiAb7WGKrgFer15rQ=0HzcKHbLjHmOi_uhrg@mail.gmail.com>
In-Reply-To: <CAN7C2SDs23pPFAHiAb7WGKrgFer15rQ=0HzcKHbLjHmOi_uhrg@mail.gmail.com>
From: Sune Brian <briansune@gmail.com>
Date: Mon, 14 Dec 2026 08:29:32 +0800
X-Gm-Features: Aa3M54ozdGkgz9prr8lE5dqAOCN_LVPqIDuymmwEkLESHhIoZcfexXjZ_scf1lw
Message-ID: <CAN7C2SC+qSs+ug=9bU3xgHvXyVRewBXA_=d9+yhf1JDj84HnJw@mail.gmail.com>
Subject: Re: [PATCH v1] COMMON: USB_ONBOARD_HUB: Add WCH-CH334(x)
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: u-boot@lists.u-boot-project.org, Marek Vasut <marek.vasut+usb@mailbox.org>,
 Tom Rini <trini@konsulko.com>, Fabrice Gasnier <fabrice.gasnier@foss.st.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, Alexey Charkov <alchark@flipper.net>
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 8:17=E2=80=AFAM Sune Brian <briansune@gmail.com> wr=
ote:
>
> On Mon, Dec 14, 2026 at 7:21=E2=80=AFAM Marek Vasut <marek.vasut@mailbox.=
org> wrote:
> >
> > On 12/13/26 3:47 AM, Sune Brian wrote:
> > > On Sun, Dec 13, 2026 at 10:37=E2=80=AFAM Sune Brian <briansune@gmail.=
com> wrote:
> > >>
> > >> On Sun, Dec 13, 2026 at 10:24=E2=80=AFAM Marek Vasut <marek.vasut@ma=
ilbox.org> wrote:
> > >>>
> > >>> On 12/6/26 10:16 AM, Brian Sune wrote:
> > >>>> Add onboard hub supplies, reset for CH334 variants.
> > >>>>
> > >>>> Suppies naming follow datasheet WCH CH334 [1].
> > >>>>
> > >>>> PID_L in datasheet only defines as "follow mode" and default is 0x=
91.
> > >>>>
> > >>>> [1] https://www.wch-ic.com/downloads/CH334DS1_PDF.html
> > >>>>
> > >>>> Signed-off-by: Brian Sune <briansune@gmail.com>
> > >>>> ---
> > >>>>    common/usb_onboard_hub.c | 9 +++++++++
> > >>>>    1 file changed, 9 insertions(+)
> > >>>>
> > >>>> diff --git a/common/usb_onboard_hub.c b/common/usb_onboard_hub.c
> > >>>> index b94101be810..f397e0deb91 100644
> > >>>> --- a/common/usb_onboard_hub.c
> > >>>> +++ b/common/usb_onboard_hub.c
> > >>>> @@ -296,6 +296,12 @@ static const struct onboard_hub_data usbhx3_d=
ata =3D {
> > >>>>        .supply_names =3D { "vdd-supply", "vdd2-supply" },
> > >>>>    };
> > >>>>
> > >>>> +static const struct onboard_hub_data wch_ch334_data =3D {
> > >>>> +     .reset_us =3D 14000,
> > >>>> +     .num_supplies =3D 2,
> > >>>> +     .supply_names =3D { "vdd33-supply", "v5-supply" },
> > >>>> +};
> > >>> Is there a matching YAML DT schema ?
> > >>
> > >
> > > So far latest U-Boot only got:
> > > ./dts/upstream/Bindings/usb/usb-hub.yaml
> > >
> > > There are no other onboard hub dts examples on the current YAML.
> > > I think it is better to follow the old style and this hub is very
> > > basic and does not have many fancy features.
> > > Meanwhile the current YAML also only gives dummy examples on both USB
> > > 2.0 and 3.0.
> > How do you describe this hub in Linux DTs, so it would pass validation =
?
>

You mean you need this [1]?
[1] https://www.kernel.org/doc/Documentation/devicetree/bindings/usb/wch%2C=
ch334.yaml
This was added to the mainstream Kernel early this year.

I am not too sure what is needed here, terribly sorry.

> I am sorry I don't familiar with validation.
> The U-Boot would like require standard
>
> hub@1 {
> compatible =3D "usb1a86,8091";
> reg =3D <1>;
> reset-gpios =3D <&gpio0 0 GPIO_ACTIVE_LOW>;
> v5-supply =3D <&hub_3v3_reg>;
> vdd33-supply =3D <&hub_3v3_reg>;
> };
>
> On Linux it is similar:
> On Linux the file : ./drivers/usb/misc/onboard_usb_dev.h
>
> hub: hub@1 {
> compatible =3D "usb1a86,8091";
> reg =3D <1>;
> reset-gpios =3D <&gpio0 0 GPIO_ACTIVE_LOW>;
> v5-supply =3D <&hub_3v3_reg>;
> vdd33-supply =3D <&hub_3v3_reg>;
> };
>
> So what you require here I am not too following.
>
> Thanks
