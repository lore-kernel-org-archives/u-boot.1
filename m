Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5378B606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 17:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HSFEXMaW;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ksvjcqcb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8FC8D80748;
	Mon, 28 Dec 2026 17:11:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q-ylNGMEwWAj; Mon, 28 Dec 2026 17:11:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A33A58068F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798477909;
	b=Sm9cWWKEQ51lYDNj36YfVUfGi/BtDmX4aQjNwNpYG14PB8Aav0vozRJ9rwkVEGR5VD9A
	 zNolPKN5f8JorzzVLM72fyG6WqyT6UEfTPEBcEq19zOs4YYdsZttImncCXlo+3Iwspo9T
	 2wMDQGc44mSaarzMxYW3VLmwHvwnum8GGuFYt4XxGevFHmJUqeYFp29aC6iIlW+wcJzu8
	 GXitL8MEN8fKr9SrGJlODoYzWv1ZZeaQEOMFmOVG9uOKh2hiWj0wE+eVfl4WLKVqRAT9l
	 YbH/lWD0SpLyGdAdqCtE6i5A8PbHylzhMkdrNYgOzA7n4DQl+wyd1rsGO49dI0Onk0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798477909;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=a2iF/py8/i8A48jbFsMA84N9h001cmrrRrtp40T1Lcw=;
	b=Jqn5ogrN6p3ke42zOeRh8mtld7nBCpAtiCBsSrx4nsgphZgdQiqJbJoxKHsWb5Ny+SwV
	 W1UIk+NXXsqMovoevyzl3gLXPjiTyYalYgwZmg9Zzk/3QjekIsWa+6uaeH/wEq+SSnIkw
	 KIQKT8KeUVQJaOUunY6CsvvQYQD2bpDoTELfiIwW55QSZZhUWbFRQmNXyR3hu5uOv2WLT
	 fi58KL0XOBvCbRXV0VGOYqBBgsL2ncCb8wNlFhXceMjvkbXKgAIpibHe7BiA4jsmR62my
	 r8eOsllfDB+yUTRfRSKHnfUuUCYNwJGhADtwUgtOU+hsALv5PrR5v3aoWPQvXRSOuFg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798477909;
	bh=a2iF/py8/i8A48jbFsMA84N9h001cmrrRrtp40T1Lcw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HSFEXMaW/pTbla2ty7uYE2DU9N88mjqRaxVLnzHUkqQeU//Qn6/an72+Ef7YYZbFd
	 oENDMH1SxsP5q/qZCpeux0v3ElSg1y+bUsaDO68TTsYUyXLsdjvfKPFij7ehC8nm1A
	 h+RJxsyBa7S6/W87DH/NbMUGerrxbN+JrE0EHj9Lw08rxT/YcZSj2RU5yVazQfXE07
	 QUCim+Jye4Poiwp1B2T2gwctvA6boqtMCM6rm9hndPiGZkRALjV7aY/UqzXc8PIQTq
	 KFCzjbKiYqJ2eKLtZpQVVkEDVv3jWTc0p6pRbh2q0GcAeegHQqslpLbCzpJ5yCfQi2
	 JSXidzZHR/qSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A33A58068F;
	Mon, 28 Dec 2026 17:11:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id BE9301A6
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 17:11:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A452F4054E
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 17:11:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aixIWjA24cAn for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 17:11:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BD8804052E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32d; helo=mail-ot1-x32d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=ksvjcqcb
Received: from mail-ot1-x32d.google.com (mail-ot1-x32d.google.com
 [IPv6:2607:f8b0:4864:20::32d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BD8804052E
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 17:11:46 +0000 (UTC)
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-86672d0adb5so3606158a34.1
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 09:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798477905; x=1799082705;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=a2iF/py8/i8A48jbFsMA84N9h001cmrrRrtp40T1Lcw=;
 b=ksvjcqcboPtlO1SJwk0dyiLP34s6qHpM0Ufj3vhOV5+nDASRl4qQo6+FT5oMs9PHIT
 PoPFKTTuWw/FFj0dAhdVHWav6CFxplNJpETxgjhxPmJUjqOaSTrtbaBzFju11NIddeWy
 lkZKQVoKNk9xbT80Aj7qP+gHZ0PkuuzXRzuNw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798477905; x=1799082705;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=a2iF/py8/i8A48jbFsMA84N9h001cmrrRrtp40T1Lcw=;
 b=KyjuArxib+VI1x8e0OYYJ1OCjyhc56hRKIb3DZq2TbrgAdBA6JX8m3oIwtkKjOP/oV
 0pEO9Lcqp5dnwhD7+oO0SIim4in0fqRf3H369wL160I2rebv9trrn8OQIECcqoeHDBIL
 cVP+yvRBuQ1bTTUbHFCPQqe1LqW3BE1qcLxVq5sJ9SNB89abfrcpEm6HTHgBIp6fMPfW
 WeJAz2tqWUZ0wjM1VfngInBkhzxSEmKsusqjEqt9wadLy+Ffa9WO3P51WSgqxwcL/3jl
 Nb2VMH9qrcfPMvmowQwEx5yuXdJ7+Yq7lUAvB94DEfhE5itGkBxAXgK6nVngBnepFI6A
 kigg==
X-Forwarded-Encrypted: i=1;
 AL+hErFG7ukFPIGJtlA59iftJpdea06D2Tqx+aOu9s3BfaTJHEKb6loyjJ4LibYag+TD9K3WEKyD08A=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uG6uvGL5HvUTVV+SJg7ckO0L0v90CRPMarf+rp7Veaqn7s2sqON
 /TH/aMgE/hawceYiubBfvxwZN0dE2qeEtWzU9i311bvkI/4A6Ri6jRkvZk/LJwVfKWg=
X-Gm-Gg: AZFdTZeVO77d3p9fymDWTCJMnD0gFbbtAtxrh687Q9o5iPtqwy4m/fv7lFShTCp+9HV
 TUQgNFKy870qFaORr5nRB1S7yDwJnv1ujT04Fan6wbNnkcVD1Y9swZ1oXTJmIJeyqNAcy9Y7eYi
 wTIivj5S3YMccPdXQtlkPVYcWnJrm+ejZI6OmQAeat/5Lx5WRT8R1GGK5mmef/1Qo9slOzgBmQ2
 +RZ/yEm+6GgGQxDvN7kfJ5/qsD3GTdMIHCs1Requg32BWJrMUKUOZFdn13otUZlzHopLIvh5SrH
 Np52fc4Hd0rZcf7xU92obaxVSiwkGlDJjctkyLUnpsu1VxhwwJRux7CBam8upWqyaPtincyTTnQ
 PU28WGxmnhFOzdkmwYbCQmSaRtAFqIIe7iUe8itoiajnfKzDCBXmSzyTMx0dEChyDOP0Yz0JoyW
 yyWdLzGZC6pC/fPzsF2DVgI6bFnHfb2HYTh1NDo720iO6kfC/lSLzC6oUSZgXHlsngqnlhwZAS/
 hgJ8rcEsQewEVEdXjKx1jpa8WW5FvtIIwUSUM3+IomW+cHGVbWjW1wbCEz0mDQ8YkKL5v5JDnUk
 f1+Q9HkT/h1/xp+BQwaOxWgC4c8jQIus1fkzOUk22XZRnNs0h4Qz5QsW50h2cRBO6HGHMz5NG5+
 0ep6+aDqlFQ6qHH0ad5UR4rH8WfQPVyzLZyrFekNTIfoDdhPh6qyaC5VC+B/9b5yA7XytK9sD9n
 keUr0JCajdefvwG1mboAh5TISgQVP9Q3KYJ0toORz+eKuui/8VBgdK
X-Received: by 2002:a05:6830:25c2:b0:866:1217:169c with SMTP id
 46e09a7af769-8668402647dmr17908745a34.5.1798477905397; 
 Mon, 28 Dec 2026 09:11:45 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86659ba63fbsm26179974a34.15.2026.12.28.09.11.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 09:11:44 -0800 (PST)
Date: Mon, 28 Dec 2026 11:11:42 -0600
From: Tom Rini <trini@konsulko.com>
To: Yangyu Chen <cyy@cyyself.name>
Cc: Mark Kettenis <kettenis@openbsd.org>, Peng Fan <peng.fan@nxp.com>,
 u-boot@lists.u-boot-project.org, Janne Grunau <j@jannau.net>
Subject: Re: [PATCH] iommu: Handle PCI devices without a device tree node
Message-ID: <20261228171142.GA3343593@bill-the-cat>
References: <tencent_4C460863A3375FAC208336ADE33C6E63CC06@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="nEaQmMXeU7d5Y2Oa"
Content-Disposition: inline
In-Reply-To: <tencent_4C460863A3375FAC208336ADE33C6E63CC06@qq.com>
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--nEaQmMXeU7d5Y2Oa
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 25, 2026 at 10:09:08AM -0500, Yangyu Chen wrote:

> PCI devices discovered through bus enumeration do not necessarily have a
> device tree node. Their IOMMU configuration may instead be provided by
> the iommu-map property of an ancestor PCI host bridge.
>=20
> dev_iommu_enable() currently returns early when !dev_has_ofnode(dev),
> preventing the existing PCI IOMMU fallback from running. Treat the
> absence of a device tree node like the absence of an iommus property so
> the existing PCI fallback handles both cases uniformly.
>=20
> Also guard dev_read_size() in dev_pci_iommu_enable() with
> dev_has_ofnode(parent) and initialize len to -ENOENT: when walking up
> through PCI bridges that lack device tree nodes, calling dev_read_size()
> without checking dev_has_ofnode(parent) would re-introduce the
> fdt_check_node_offset_() panic fixed by efc9be77d851 in SPL
> (SPL_OF_LIBFDT_ASSUME_MASK=3D0xFF).
>=20
> This fixes initialization of the Fresco Logic FL1100 USB-A xHCI
> controller (0000:02:00.0) on the Apple Mac mini (M1, j274), where the
> corresponding DART (pcie0_dart_1) is otherwise not enabled and xHCI
> commands time out with "XHCI timeout on event type 33".
>=20
> Fixes: efc9be77d851 ("iommu: Validate device tree node in dev_iommu_enabl=
e")
> Signed-off-by: Yangyu Chen <cyy@cyyself.name>

This problem is addressed in:
https://patchwork.ozlabs.org/project/uboot/patch/ad93be56-7d0f-ef0f-6c46-3c=
0d3bca337a@iakov.de/
Thanks.

--=20
Tom

--nEaQmMXeU7d5Y2Oa
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCazKYSwAKCRAr4qD1Cr/k
CkoCAQCQYvyB+7NP+VOzOJWJuCkGvBKgpnWiOeg6JxDXhR5TeAD+M5CaJydznMVE
ghCdkQDxyyDqFhvJRI2BXvXxcCu5TAo=
=O14k
-----END PGP SIGNATURE-----

--nEaQmMXeU7d5Y2Oa--
