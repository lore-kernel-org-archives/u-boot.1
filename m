Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED94606A339
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 19:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=o3j/fsmZ;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=CymMiGlR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 08A5360A58;
	Tue,  1 Dec 2026 19:47:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iBbBouVZcYNQ; Tue,  1 Dec 2026 19:47:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CA62F6088C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796154469;
	b=iqIj0uzULU4sgY04YeCLxfm4JrwtPQMHYZcsmJW4d0QZWYHR5jLVjvEdFCmp8hpPCv1h
	 +wX1l8QThGRInwh39H+pdgnAKDsdBwgCHx2aZqZcu68cyV3to4lgFNpOIip5zTSFdf4dd
	 FdDB5DFsDdrSdLWVAECoeGYrsG59yRE6vd1+DpYMai0hYnbzV0I34qo/wuhzl9G70AiIU
	 WCAAyWUPcDqgiMKA4cisWGFW69mIN39Re1U+PIzHPpTjgEjATVUIsvKt1JLtB4hin8+ZX
	 Nn9/QEDk+OTtVuttKWn1Cnssq233qosPMLRXHnM7lOM8Cxh34FDUnSSjIO8PWowcYpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796154469;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=oBwCIDNz5/FQl8o72L37OdVUiHyBTminC53R0mR8ZxM=;
	b=W01jW5UjZs2ghk73OoywwtYWktcxF/sVUDcl6Itp6h4jzYZIkN0IFXCBQV+2ePYT+bca
	 5HN81jy3w7XX3mbc+7m4F0V/25FEOZ21Otqg1xBN4nAx+4uXn93yrsBXYL35b4VVKpgbb
	 gntIczevNfgvk9VsIDeofz99xadUx2VgifwzjjAl9SqYXkJzhKPTDuDW65uffv1E543Fw
	 07ek5CQo8xK8y9DQLS3P7tETFoVtRDNDDZpu0FfxX2+lX1kh+oXyZxJMB6/dvjMItSOnE
	 OgYAx0MXK4VAzyI0SgmtRGqQErnWKCaTA5IINPYHeKn4RTEmKKr2u8nMy6JJapOfUMA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=CymMiGlR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796154468;
	bh=oBwCIDNz5/FQl8o72L37OdVUiHyBTminC53R0mR8ZxM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=o3j/fsmZU9AjvCnzMqavgr0iAvFJnCem+NynyXa/FtoJZ5J29t9XHz5w9baNow3T6
	 QKYaix1FRr0cK6KwVYN/B9/dfrVdtiv6SYgoKrya3UA76/OMUcZiMGMJkppd5kc/kp
	 SzsrZxCIIus7QHqWauH83zlPgMU2+SlBLnHCbylWXgKflukEaCASD+Y8Z6o6rZOjiA
	 bkeO+M4ZtJV9aWFTKwsfTuIQHpS8O9g5HK2NUflykDbCy5kn4XcYTzZLYSEPnh/A72
	 v6imPIKA3qQ8jpELS7/BL2424ZmEUHdNh4ZKWuylokgo8Zmq/2A0r8LUSZzNkUhjkV
	 bkm2igdgEbywg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CA62F6088C;
	Tue,  1 Dec 2026 19:47:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A68FD4E0
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 19:47:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8BFD16088C
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 19:47:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pmKhberERTpr for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 19:47:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4A7D560750
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::34; helo=mail-oa1-x34.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=CymMiGlR
Received: from mail-oa1-x34.google.com (mail-oa1-x34.google.com
 [IPv6:2001:4860:4864:20::34])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4A7D560750
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 19:47:45 +0000 (UTC)
Received: by mail-oa1-x34.google.com with SMTP id
 586e51a60fabf-4a76f0cce5fso5513043fac.2
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 11:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796154465; x=1796759265;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=oBwCIDNz5/FQl8o72L37OdVUiHyBTminC53R0mR8ZxM=;
 b=CymMiGlRQ41EjTwhHwD1Kkkql7FYOTFjKnkaHHoPk3dO1/JCSGWxjMLzapR/lY/b4c
 Jt1xLuPbRdbco0v9muiNgEGoJCsadp+F9cxUcg9oN1IyOXJCnysdVu2Z4cMSpDx4Qecg
 c5VLxsNfPRycr5QKj4JWvQ3NUEvCbjdNiyO8o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796154465; x=1796759265;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oBwCIDNz5/FQl8o72L37OdVUiHyBTminC53R0mR8ZxM=;
 b=TwcuIVodlhMCd6k9/gfhO6wKz6aeBoXnEWH+ueoGydx8oOpXYNc6OYlvAEDxscgeqz
 e824h5Yb6lfStGPh98yGoi7SOWVdfuoZF7c6EdLI+vyLMsA860BezPeo0+byyzOkFdms
 EBoHp0hgbWWWoPsAvdcDAPiUlneqhZ7S72pb5rvCqFQDyaQpiD38JCxA7B9TtVjwLnOc
 +n2AHzHHSLwZGnwz5ufLTzsdlUyDM8heyHhpiiFNu1oXwzNCoe0ka4fYxKSZ7qPOM3fV
 0vBw2ad7x9GSeg++hIfmm34jy6DmT/firBsxkRMPcwrYPIqQ4WAogf/wtmhVoNmVaY6W
 bAww==
X-Forwarded-Encrypted: i=1;
 AL+hErGwjPdifjfUiYHa9CVARYQp5lGXQOOfejVMCZFzWauuRby6fZhhG9wxsBOtgaThrdlPRxxEypU=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/VlgRc40AylrUezvAUkEjLTqjGb9VSuiQNdqZrk1RgNrk02fS8
 7FzuQXlf9CiXz/k0HQ6lMGoL/J5lgC4+0LZzuHXkZlLDtBPVyxhUh/zTK1OxvsKwztM=
X-Gm-Gg: AZFdTZf4irSznsdVV2JEUQ3q2UvMcXQnIaMOw7DJAzqLCsmkoBx8KHSP16oJFXZK3Py
 0Z453BA0zibiQbVsKra8Ho1UK/hQOMYrYY291YUprdkO4G0WC/Pz7WRiSBIEpw9toBjQJE15FiK
 IyYOOgHm9Ap7iZZkgUKuOjklmt9F4excmtqTURyvAMHPVCyJuXph7dCNnR7RgWa4evSStqaln8p
 pjArPAIUCaK04XRCti0Q5GXCguuLEg+lK0Blelg7tJWw3S4ANHaxknGh9iy44TVc3TrAilRTiaA
 pUnKNvwDYucnyMfIN0WoWdXQjbWFGmJIUynayr539vEFhRHpt4RZbfm1cOk3J6c/CXrBcwCOwq4
 Ro2q434CRMhdA/WBCF6L0lpynJmwzCRrrukcPA0XSHppzK2ZIJzWBAfNeP5Mly5MJC2jOvvkgnk
 FDonOYvc4G/Fi4uVt7LzkKg8OfCf4UyFmcKbg2H1amR0IXMj05vRSo4OfH3oTpZ3ux+Z4yrUqAN
 RaFGQVa/yGi1+BcmZ9OMNZfLCyLYIGkfi/xONsFNU0P7zSqBYeL9rqxZ8KpMhuU0GpiMv2CPXgR
 aDIANbCbAdOEU3N8gKJdH2cH4B68Wymf16I7avFPoOXtInxVIW4NDoB6JbobzTjL6XlpGypGGAd
 O/lHGOrU5WoRyeeh8mbCHzLFn6bXsuAw8i8ipSxZ3iCkFIqFH9MXIL8sTlWZAvhrHSnP3DyFYXH
 yg+t8Qh3Dk6Uz1m8KQfUbEzg0Yxwg7YQ==
X-Received: by 2002:a05:6808:f07:b0:4cb:f21b:6f91 with SMTP id
 5614622812f47-57a0a719e9bmr42814432b6e.36.1796154464768; 
 Tue, 01 Dec 2026 11:47:44 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc60497300sm34594464fac.11.2026.12.01.11.47.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:47:43 -0800 (PST)
Date: Tue, 1 Dec 2026 13:47:40 -0600
From: Tom Rini <trini@konsulko.com>
To: "Julien Panis (TI)" <jpanis@baylibre.com>
Cc: Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Jagan Teki <jagan@openedev.com>, u-boot@lists.u-boot-project.org,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Stefan Roese <sr@denx.de>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Adam Ford <aford173@gmail.com>, "Andrew F. Davis" <afd@ti.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Chris Packham <judge.packham@gmail.com>, Judith Mendez <jm@ti.com>,
 Sebin Francis <sebin.francis@ti.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Subject: Re: [PATCH 5/6] configs: am57xx: Switch to upstream devicetree
Message-ID: <20261201194740.GX3176972@bill-the-cat>
References: <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-0-c4a23003593e@baylibre.com>
 <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-5-c4a23003593e@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="MhbVQd9vgES/JU4i"
Content-Disposition: inline
In-Reply-To: <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-5-c4a23003593e@baylibre.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--MhbVQd9vgES/JU4i
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 01, 2026 at 05:51:26PM +0100, Julien Panis (TI) wrote:
> From: "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>
>=20
> Switch to OF_UPSTREAM using the upstream devicetrees instead of the
> uboot ones.
>=20
> Upstream has all devices below simple-pm-bus and ti,sysc nodes, so a
> few more drivers are needed and omap5-u-boot.dtsi needs some fixups.
> ipu1_rst and ipu2_rst don't exist upstream.
>=20
> Signed-off-by: Markus Schneider-Pargmann (TI) <msp@baylibre.com>
> Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
> ---
>  arch/arm/dts/dra7-ipu-common-early-boot.dtsi |  8 -----
>  arch/arm/dts/omap5-u-boot.dtsi               | 49 ++++++++++++++++++++++=
++++++

So what is the plan to upstream arch/arm/dts/omap5-u-boot.dtsi content?
And, are there am57xx platforms not using OF_UPSTREAM after this? If
not, we should make sure it's an imply at the OMAP54XX level, and so
drop the ifdefs. If there are other platforms, can we CC those
maintainers and see if they can easily move to OF_UPSTREAM on top of
your series? Thanks.

--=20
Tom

--MhbVQd9vgES/JU4i
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaw8kWQAKCRAr4qD1Cr/k
CoOHAQC8SWkulkUx2cA8X4xaDghjJLPaGZMNpC8rt00s1jpuqQD8D6zvSota9Qp6
kmXbQ9BDnmgOPiNw/HNGeV4dLQboxwI=
=3yLD
-----END PGP SIGNATURE-----

--MhbVQd9vgES/JU4i--
