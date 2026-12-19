Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA99606A32D
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 04:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rSh+FlCl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1vQWBFP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A9B6640B71;
	Sat, 19 Dec 2026 04:18:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Nq5hV8Nem9p2; Sat, 19 Dec 2026 04:18:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E452040B74
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797653902;
	b=LX8g+dqhclRJrFGpysBUw/wa4RoDZ7t0zkKIYXmK8AxuI++z2oFYjX0tHBKa6O2reCux
	 JlxM9TwP89vpI1MhMW9Zi7JoGSHiul3W3iezanlvYHGe8KWCOdW117bS+IGqHpPd7qovN
	 Ce16s4upcYtLM8xB1QLJhxFZTcKI+QZ5rTT6oqjpKup+L1YVKE2e46VWmkolVsDxGl6Gf
	 ZO0jQcOdNIeJdcndgGKrZekULGjW5yc3jhMUH5oLKAZ7ON51t+f2+pdcr/7ym7vtSyeWE
	 fX5ZVhxEjHa4QDytk+koFaaL+Tjbqe/WO+DBoAn4sS3PjUiABi01Lp86IbC1dXhQeew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797653902;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7eE4Qwbqt3LFeTwR+xo08nasI1EVUL8S5a4Cds2hPxE=;
	b=Gs66OnEo0m45+1rzVxEcR8ZaowuRkgorqs/GytQEumF0Kv6+uzPU1cYp2huAG3OMK0BW
	 o04/RliL800a9JVB6XTT7+sS4aSK6+m/wLE/JPwDQbQSGYOky6RRXnEXL72+dwvJ4Jkb4
	 /xMXCnMxUL0rUX3cggg06/CwmijJhhE8A9eEGU+R40nGnRTfyunXy00bD/yCTWvA9oJgn
	 anS0wgU4ti2mK3HPh36OXbj/9R/+jeVBSCuFCgyyjbrcLVLjWnk4d4OSuEAZF3izwNKKO
	 hQ8OknUMkw5ilwIEmnpQIUHifADLh22kfiEm7ntDLupHcR8iLgfks0dHz94kLRdZ3OQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797653902;
	bh=7eE4Qwbqt3LFeTwR+xo08nasI1EVUL8S5a4Cds2hPxE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rSh+FlCl1X/lmojsTb4Nrkf5naIoBO9tkAA0L0Z7i00/fJk1Cj401GkQOP+p7Nya2
	 S+mGVPefyuIR36Rv5s9aloe9cw5/aJs0cMIQygOhcJRxmGx6zlBYuwc4aKDN8xVUFz
	 vU4G0Sog7GuKLuIwDq5dGN6FZd/rWYCVrXuMKjSBKKhj9zMsjWGi89FuSWSuuzBccm
	 tb5aRk6Yz/mxx4oCWbmgicuu8dpZZBBqVzSSMWDySZTxb4fFx5Vj76JXldbEERXiHy
	 iiC0mMxnaAINvZn+Siy93CfabXmgfOPmouhtyBz+plwFz29T99N6wPf5RWpkCca0Bz
	 rwefC15/cR1/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E452040B74;
	Sat, 19 Dec 2026 04:18:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7BC5530A
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 04:18:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 61C0660697
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 04:18:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7V73Z55vP_Vp for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 04:18:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 277B66066B
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=dolphine1209@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=l1vQWBFP
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 277B66066B
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 04:18:18 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c599d98db65so7610566b.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 20:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797653897; x=1798258697;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7eE4Qwbqt3LFeTwR+xo08nasI1EVUL8S5a4Cds2hPxE=;
 b=l1vQWBFP7ei+jLKCyb+GSayCbk3GYHcwIqhv64h2SB3uLRHRagB8FXLGrPvD3KnjDi
 4+H3Rk956yLYICCXajmLg2tFphXV0eXLonUZx1KgirXVDxSg6ZNcrmGLwGN6ywySJLmp
 5Jc24Vq9Rqtjh/rtWJg1VRhMUI62B2A+t2Tra1UHnxVjMP4brKrgukuQOPQ55UwOsZ9K
 fUrr0BtjXWAnnhk4UVaGTiMmEU4fYpylOM277/hnXC5UfmQXlSYo28MBcfzQcyGlaeU9
 8zgu6nvqD0ZlfbvTrdPHKSzV+s+dHaQY5nIV1/AUrXmFfwhJ3u9fLJZCU/aVwIqPsA8m
 a76g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797653897; x=1798258697;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=7eE4Qwbqt3LFeTwR+xo08nasI1EVUL8S5a4Cds2hPxE=;
 b=B69Lo7K8vnWcSFzD7dGmaV/6FBeWwntr4i9OPD1jiYohVRqR5ZNStcwrS1sAszrNt8
 Oh0L57z/FhZmlPP3VWjzvtHXg0uCoOUHkYoze+AisYXdRVhf+77OIPMsR7mqe3+Jy3zl
 DF/3hKUTcnwcWgRlE/G4KqDGmhR3QAndiQQFlk0d1qIeAIlTMJSrZKOzFnPweaGQLVus
 e0+eLauZ6iiQ/c1xovNzWsAO1Z5Xt8cZUK+FNhq0RvBW/9EbTPeE8NuhzEIlsZiOgV4E
 QBXGZQu9W4VerOCImFmib6PxZLgy6uCJcr1bspgaNK/UrdK7740Swt4Qs1SUYxyfwb7R
 MtUg==
X-Gm-Message-State: AB4q+uFFQG/xdqpjagIeRcWEWR3jUqCo6FrULAKupBQ0+hyRJS4b+U1E
 +DBJAJOgSX+1yBzbSykVAomGWsu+thX535WF1npHdlkypBMokE9QNuq74GhJBZ3VSU6Feezi4NU
 dgY7l4wdUKnv48LdECih2/88lTWhVKvQ=
X-Gm-Gg: AZFdTZd6k5b73SW/xNWjO6VdtkUvvNARNQ9umrcuvCCrjGX6kCT5ysqK7gZLw4/3OAN
 QhV/shlwfGeCWqUfDC7wVliiqmTrT2SZ5n/XcX1Rj0gvxaT1NifVYkafd3xOJiNDvcSbHFvE7A2
 H5D/369vDOToFp1HZpWPKFHVksTokDeSRP4erRBD9McOd8PviiQQnMWGLYAoajyxwW/TvwNr28Y
 es6pQ9XkRLIBXXij9ORFtIOa6zUY66l4NP5CX4BhmyAJB0FRUIWU1JvffJvJFdWUWhPB1pZK0rq
 Z7006mYSwOc1PYAsbFYtXzJ4WtHWuyYoatKFW6fUJ2mnYF5CmNTtpjXxONMS7iyLKeQ6VyNn5n5
 /R73FQztqag09gRfPDensOS0TyqFTK1stG9irvmpRC0yGnrbZUK3u7rithzvatfTWJear6RAwb8
 RPTmgNUpqpN1FtyUHfhMD/MRtbZRNRxz6Wvi1s6/ASxutiVxV+un+/7gucLydq1l7ajLo4Y4t7r
 j2o4yQSmMiNMh6/BeuwV1hlwolmLYk=
X-Received: by 2002:a17:907:86a1:b0:c55:678c:5cf0 with SMTP id
 a640c23a62f3a-c599c655b36mr19870866b.13.1797653896579; Fri, 18 Dec 2026
 20:18:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218213713.3818680-1-dolphine1209@gmail.com>
 <d89b4fc1-29a0-4998-84ee-7c74d73b8900@mailbox.org>
In-Reply-To: <d89b4fc1-29a0-4998-84ee-7c74d73b8900@mailbox.org>
From: Shi Liang <dolphine1209@gmail.com>
Date: Fri, 18 Dec 2026 23:18:04 -0500
X-Gm-Features: Aa3M54rkr95Xt4TUq3vamRs7CuZNQRYrv9nrhb8NTqWdOzwkOrfDt5__9-LEOrQ
Message-ID: <CAJDWMwQBRR1WMu76Z8-Y+JOnyJc6_QWJSZp7tgUtVqNeU7-f4Q@mail.gmail.com>
Subject: Re: [PATCH] usb: storage: support USB drives above 2 TiB
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: u-boot@lists.u-boot-project.org, marek.vasut+usb@mailbox.org, 
 trini@konsulko.com
Content-Type: multipart/alternative; boundary="000000000000ef50b80662f4e910"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=0.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USB_DRIVES autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000ef50b80662f4e910
Content-Type: text/plain; charset="UTF-8"

Hi Marek,

My original implementation followed the existing convention in
drivers/scsi/scsi.c, drivers/ata/ahci.c and drivers/block/ide.c,
and was intended to avoid increasing the binary size on boards
without 64-bit LBA support.

However, I agree that the USB storage implementation can be
independent of CONFIG_SYS_64BIT_LBA. The capacity validation already
ensures that capacities exceeding the range of lbaint_t are rejected
rather than silently truncated.

I have removed the CONFIG_SYS_64BIT_LBA guards and tested both
configurations.

Removing the guards increases u-boot.bin by 624 bytes on
qemu_arm_defconfig with CONFIG_SYS_64BIT_LBA disabled. With
CONFIG_SYS_64BIT_LBA enabled on qemu_arm64_defconfig, the resulting
binaries are identical.

I'll send v2 shortly.

Thanks,
Shi

--000000000000ef50b80662f4e910
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Marek,<br><p>My original implementation followed the ex=
isting convention in<br>drivers/scsi/scsi.c, drivers/ata/ahci.c and drivers=
/block/ide.c,<br>and was intended to avoid increasing the binary size on bo=
ards<br>without 64-bit LBA support.</p><p>However, I agree that the USB sto=
rage implementation can be<br>independent of CONFIG_SYS_64BIT_LBA. The capa=
city validation already<br>ensures that capacities exceeding the range of l=
baint_t are rejected<br>rather than silently truncated.</p><p>I have remove=
d the CONFIG_SYS_64BIT_LBA guards and tested both<br>configurations.</p><p>=
Removing the guards increases u-boot.bin by 624 bytes on<br>qemu_arm_defcon=
fig with CONFIG_SYS_64BIT_LBA disabled. With<br>CONFIG_SYS_64BIT_LBA enable=
d on qemu_arm64_defconfig, the resulting<br>binaries are identical.</p><p>I=
&#39;ll send v2 shortly.</p><p>Thanks,<br>Shi</p></div>

--000000000000ef50b80662f4e910--
