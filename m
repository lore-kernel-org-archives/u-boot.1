Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5B9606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 17:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Z93aOifd;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=rrpnDRYU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6396D8219B;
	Fri, 18 Dec 2026 17:33:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RcbhGIzC9H-i; Fri, 18 Dec 2026 17:33:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B0BDD8222E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797615201;
	b=A1vchmEM0pX+BQyyadxjHU+EO+YoqL/7osatjHuS38SQ9z8teJnpA26HBMO2RVt4qQ67
	 lNtvbiWCSc0wYSLQj7JrdRpv3aOJ6GW6rpRpJry1mYUON4yedhWP2J470P0LGs63J8paZ
	 LhPOZbkTQYMXtevMMX3xFZaHGVJ3hqDqf+8XoCAeYnZy0Z+96Xtz1PLsNnxHSYTEBUTbi
	 RL4o6tAPITTCMaiL4thQ72N0nhUCT2RzXJKpOniChGG8Z9FTOZ+7XFkhdNdjBXvQSn+EN
	 bdghc6f9iXhYFBGhr2qOK2Gog+iTmRkMG/tcezSMdZ8+mk5tXc21VrsoWuU/7tTKcAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797615201;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=cyupe4GIoXPxl5bApgPPsBsAAgjTkZhLskkCSKdmUlY=;
	b=iLXIrrlqrg22CDu2iD0PqXW9SOiby19gyUePVykpzOn0m03V6ocmJ6f89NIw/hhb0K9l
	 T1e5iT3GVrd+2gDtfqdVBu2u/dnn7xYCHV1GpY5PgrUhtFpNPALj6o6wEIW8kxmDud3Pm
	 2pUHJjLhKhM9RlyLekP3WjXoQuJ0qqZScoCCvoNvBXtkEfKmQ9CBX8NZReMnfIGlfwKwX
	 cq7b/mOgkG83fkGm7K15DXLxYAxtIcoTjHAObnSI2DtSQogk5KroWkmHb918R2ZE37MUE
	 6SgprkH76V2fs75W6miA7AkYZPjYjuLmGqY4VdgR9DxVTcT443K8aMUDKftEzGgqDqQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797615201;
	bh=cyupe4GIoXPxl5bApgPPsBsAAgjTkZhLskkCSKdmUlY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z93aOifdu9z4nWvZd95l3D66bzzEJ25fF/CvQHxvQxkgqhfSEMQKJXxd+nWhkos/i
	 wn0AWxDKvIekesGS6SEN+EAHq4v4+Rfhc+74pGAPSJUpGdWcZYhi9cdKoAXQAh/y61
	 kwo7JoB9aIbRjsJn7Wfj/ihVlUciyKLmhZWlx4wQq83tRkNMc1XT9N/onPGaF+LzRE
	 xX27MaHvxg2edVmdYeThc9nA8uW65L9g5iUthfLEMvBl+c3qJWvHLb1tHQYMpruMg4
	 gGuIRJxL3Q8OFu7tFkGhmi5w6XrepELu4L8reQhGWDazpNAhuUFO3rBg4/Uva+bdAN
	 ULeTLzclenP/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B0BDD8222E;
	Fri, 18 Dec 2026 17:33:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 45C94F3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:33:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2F61540128
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:33:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8WrSIT4jJJ30 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 17:33:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7C58540097
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::333; helo=mail-ot1-x333.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=rrpnDRYU
Received: from mail-ot1-x333.google.com (mail-ot1-x333.google.com
 [IPv6:2607:f8b0:4864:20::333])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7C58540097
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:33:18 +0000 (UTC)
Received: by mail-ot1-x333.google.com with SMTP id
 46e09a7af769-8629ef8613aso819662a34.3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797615198; x=1798219998;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cyupe4GIoXPxl5bApgPPsBsAAgjTkZhLskkCSKdmUlY=;
 b=rrpnDRYUxgNKQ5AedCHF9/+iNhIVWIrCaAd7EBikZtEIew8DPit3MjYe2nsE8yfYkX
 jKGHG4U0wgX9BGmllKcP5WIzWh66Yv1+FE3oK4/zL5TiiOTEaGXHGosrAX1JyKmmKuSd
 9hM2Rr/XCoVdiVA9MDIzbVsViDleH16c2s7e8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797615198; x=1798219998;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cyupe4GIoXPxl5bApgPPsBsAAgjTkZhLskkCSKdmUlY=;
 b=TKNfWm11gu8yzyIG35d0xg4uKbimCbzJr4Csd2f+S/NVq86GOOUCL95NYIB/e0oW+b
 EzOZxwgMZSonJrfQZy8ECbpScWHdVXTqzQdB6Zr15Q5U9+fRAayln+0vriMx8x1eYbrG
 omd7ZbjYiXykRokDrDTkR+isHdkpI1Am0FEpEVOaGs89OLGgzbsAA6HhsyrqkN/zkLPW
 Edl5zhgR2DFoe+Vgk0LCjVP5seZ3APa0wlk+tz9IsiD4h6RPYJh+kh8p88j/CCdjTpAV
 4Kju3VbYsPZ0EbAVjv59Gfad77y2Aj59Q1V7Ils99CCtIGKYuypPqY3YJ7lJJ5xYq8YL
 5iwA==
X-Gm-Message-State: AB4q+uFFHBvBjvI3ByH3vYATDnmOhn3n0/lhJJU9j+dofR5jAXZonsfM
 pChIA75b0TpsKdPhWbww6d0ONwQsfk04tLgo6ZkXVLGURhnPbkikZg+39iFdRuPU63xZumhr6TK
 kSM80WOcWM6TR
X-Gm-Gg: AZFdTZe0Y3BNVl76tKKKWi4QZ9no4pyH/OhXjUIXm5HAAKM0v8Q7QKzWsM70JVWSzcr
 xyv8w+hWQwocvqyEwJapbFPGyK+4qlX3AykHm9fdT0WueaHm6DLMld/gx68aU3a/zEJUnEBFFXh
 253SoifEt3uJAWiMwcycVMMUQr20YYUzHeDS45BdveiqOBgZkFh0sxkafrKH3VDxQrgq+HJ+cxB
 68FWQb1GV2Oe9ImstL6Yw1RhaMonippGkPbBSYMPUdtO13URbKSgazAMD+COgkqAlfRN4rAF/vj
 A+Kx5glU4okB9lTqoj5vdWFozgmiUuPiqIGeOMUyO9nr5WZgb5FooTILfI5/hC0ZnDwF2srkwW/
 xM/JxDH3msFaLpDbgyxOLIiKq+A75Di3pJOPlW4p+5PQxoNLjSp+raKgOlIcWeWvY8Wfasin/H5
 8t1C8gYTTCI4QgFGKGD9VXf4NzM1qeAesCSizTqfNC4V2nRsA7RR5OZegTTqvIPE/7mvi5aH76b
 NZdh4hJ388BoV/AR+Ew04/HlgIBSDHo5sjeGmGaERNk4UxtwhwCjayBJNsaiX0PfW5je56Qp08V
 Jf9vdu4RhgSljBq4YOuSXPwhZz3R0rvAJmXv4eob/DlJNAO/QSU9rqq4nDBdcWtDBIGzm6Dc/dJ
 xaDLf/hBUAv0A+BqekOXiMEhNIKn6QMX3GSjxzFcNFWlKTCy0wXEdGgKB/R0xzQtgIzP8AkuaMw
 0wbex3RShkFOPlE55DM1QD1Xi1kG1ez/LzPczhapB/pr/CCUYibLr1
X-Received: by 2002:a05:6808:c3ec:b0:571:ceaa:3e29 with SMTP id
 5614622812f47-5826bc466ddmr4566804b6e.0.1797615197986; 
 Fri, 18 Dec 2026 09:33:17 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043e90b5dsm9475177b6e.12.2026.12.18.09.33.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 09:33:17 -0800 (PST)
Date: Fri, 18 Dec 2026 11:33:15 -0600
From: Tom Rini <trini@konsulko.com>
To: Benedikt Lang <ben.lang@hexdev.de>
Cc: u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] ahci: handle non-contiguous implemented ports
Message-ID: <20261218173315.GA1479502@bill-the-cat>
References: <20261201-ahci-sparse-ports-v1-1-7d0a17412b57@hexdev.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="9DhE/44yvvHHEZAr"
Content-Disposition: inline
In-Reply-To: <20261201-ahci-sparse-ports-v1-1-7d0a17412b57@hexdev.de>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--9DhE/44yvvHHEZAr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 01, 2026 at 11:36:50AM +0100, Benedikt Lang wrote:

> An implemented port can be skipped during SCSI scanning if its
> physical port index is outside the range derived from CAP.NP.
[snip]
> ---
> base-commit: ece349ade2973e220f524ce59e59711cc919263f
> change-id: 20261109-ahci-sparse-ports-03e383ebfe4e
>=20
> Best regards,
> --=20
> Benedikt Lang
> <feff>hexDEV GmbH

I had to pull this out in to an editor to confirm, but where I've edited
your message to have '<feff>' your email had the otherwise-invisible
UTF-16 character '0xfeff'. b4 was not happy about that, and so I had to
confirm it before applying the patch.

--=20
Tom

--9DhE/44yvvHHEZAr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayVuVwAKCRAr4qD1Cr/k
CgToAQCsyyTDiBEvPwIW728kcXktbgYxPdhXMJvMsajWGNfu5QEA7wSqmIIddRCi
BDR6yKPV6q6LlVKQhQbrZ+zRKym5ZwM=
=hyCa
-----END PGP SIGNATURE-----

--9DhE/44yvvHHEZAr--
