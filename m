Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE696606A31D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 01:03:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JAETpzrL;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=l89x6Ssw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B21F60F39;
	Fri, 18 Dec 2026 01:03:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id On5NQQ8zWU73; Fri, 18 Dec 2026 01:03:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6857660F6E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797555786;
	b=pk1S0H+8IYJpPYJDBwoCUCZxgpsAZ2aSmJ4lmvuW+nb5sLxV2wIJx6BuFvezMquaTqoN
	 LexYp4BGZeUNDmxBHINupCcMoXleCG1kfNxWqzJevEPAD7BtMExHxIByApx4PCzBZgHat
	 9r4KwHRp/i5WranepOK3WNzkEMm6OFvHfmhy+zVJThe3PS3OX2wUAq1kIrFOz1hUZa14l
	 XV59LTIGQXk822VFOiVScWrwBHHYB4jdiAvTSZe8q17JeKDTFbS7ShOcPjQjNktspoLns
	 x7qBycmoqsDx2MIlO3HeppbxiQhn77CEGKM1K6pv5A2Qg88CcUKrN7RfUoGC6NhrpCA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797555786;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Qgyt0IPOSsvZby3ZVvHi6QtWGHr448Wev9KUJTuO+KI=;
	b=Q0yhn6LJBR5qQJ6eubfjyHXzJ0ln69zypMZx4B+qFhgLWucCDr1meIXZjoM5za7x+QAP
	 0atKpDXqhlIGuHwD9JLiKLjjuUVFCDT2yDk1BLSxxWFKl56IjQ6k1tkxWJ7+GdNl2KF+H
	 j/ZmXRtgRpOSLQQDRsoq0T9xgGn4tbgzW3CvRadTZznYs2L4PLVhglus25supQcKanVkb
	 p89nwbjHwXejXfXK0DREPKHTKsbrr7Jh5SwUXlDT6moz933UzfBpcXUl1sagPVEONkJo3
	 0rfvFGiw4yOtuBiQDKltwdu78DuSCSijxVLbJmtiErO5hT9dv/C4FEejOl6UtJEBlCA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797555786;
	bh=Qgyt0IPOSsvZby3ZVvHi6QtWGHr448Wev9KUJTuO+KI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JAETpzrLjLxPHmPZj9f+UeRdgT4ebZ0yvqAUUccmMYeErDuLW4OZ26GexYmCd4u7W
	 Rsl6XiOJO8TkWOfHp7i2+kOqgyPkwjDu9jxg/j35+YkuI6sXC6hTlDc4pCO0O4+egY
	 xFfs/UltdKv+vGAhITONkJ26yTPp8E82ilPtlPiZdllP0gpbOvBVFrLsz18mWRSArm
	 888xC9ujFSlQEt3y45mJwihCN9WR9XM7jH4EUJvVuCWX9OO0dvA34uVW30qFvcEVHO
	 OMMzNSSjzPKtESSOUxBdhUpZCFJmrJsX+qLMM2KCNz7QXi/Nz4u5JefF/u+iv6zYMh
	 +zdJcAq6El1eg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6857660F6E;
	Fri, 18 Dec 2026 01:03:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 576B8F3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:03:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3DD8840DE0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:03:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VETLAVEptWVj for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 01:03:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 910FB40D9E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2c; helo=mail-oo1-xc2c.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=l89x6Ssw
Received: from mail-oo1-xc2c.google.com (mail-oo1-xc2c.google.com
 [IPv6:2607:f8b0:4864:20::c2c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 910FB40D9E
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:03:02 +0000 (UTC)
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-721a72788bcso538230eaf.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797555781; x=1798160581;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Qgyt0IPOSsvZby3ZVvHi6QtWGHr448Wev9KUJTuO+KI=;
 b=l89x6Ssw8VlLfmVqCDyokDgEmkzidxRBFFBxgWxZZ9SOV6DeaETlP0bWCF2mF4rPew
 R+aw1Z3OV5uCY+m7Vz6PqUf/q3WMAX6LpqaqWTt4HRnLoYPRElCD+YsmmCG05I6TT152
 VeAoa/5ppcm0kaKzu8tJABEBDh0fJgO/Q5DLc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797555781; x=1798160581;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Qgyt0IPOSsvZby3ZVvHi6QtWGHr448Wev9KUJTuO+KI=;
 b=O0K0eXf8eIFp3yYsGmYd+1mYRT7U8Tm2gyco7h/0Eaosqa1h/UYF3azug5MdYs3Dg5
 Ts24WJ2CNjMQnpuIq9x8hNQ9NrKC4eT/CC4SuhF2TCS0jFhkdNQ1rmM2bXi4kqDV4iOH
 y8PFfFl3/mj+X0/LMJQiL87nZ19JXKg2rNmED7IEJ1lnT0Q5INd4a8hCoNslMo/lXmde
 mF7Uf3tzF6Z0wQGfWYKy9MZjPmYkahWS0oUF6j6fVw1oyGQr/REE8Doh5PGQshXu7ZvV
 ku4+WuncRRabVmIk2UfksMV0VAQcN0akHAK5KXSc0o73uk8lCeivSi3ZR2ePatNX4PHI
 IKjQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEftS3ThxYN9TDSYFoybvwcl8nacBnzOGHjyakDoTdzlHN/tpQuKkVHR7kb4plVme6JY3D37AA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEFLaTdYOqPmkZZ5LMysxheUnh5pgDuv/bLW28narQtj2DdIqFa
 9oTymfRK7PgMKQbcTWt7ywb0gXtCjqyxB9ejrw4IjsjHBI6jQ4d/jJXQvVV7acPFkxTHuOzkzz8
 UBcpituZg8hAq
X-Gm-Gg: AZFdTZc78bsZhB92VCaWsoLKmfNbsECs/GXMnGuQqZK6kaOGfxgAYGvShBDyQQKiOhY
 XnEezV/ts4hOVU+PFLGMZ4F0Qw5WTd9SunBjU3hcZWOvwlv1Z0jEp7+WTah4gi0VHYPWojgHfkg
 iVKoEv18dLpA24ey3lE/inbULLFOBijk50PC3tcXJZtY55zoCIlyn1wKv9BLh/0VJh9puoldmas
 kiGRVv+38sBWy2cKMlYAoEtQTNvd0KM3CgXGTNEmiy+d+WncTVdpEdM1he71TFBWjE7Gxo5vyhk
 77xPwwh1tTWzgKc3eDip/BsDeoNITZEkr+Pv+vGkzUahOQpNnEUKX/HPRXmvV0Pys1j3lhCPiLQ
 5FJFHiO9f8jusEAQ7ZVLChmnkEpCdVED0A1rkf7bw6B6h/HYeNBTRNDMKeQe01ixTS84J+SZ86E
 WPMJyc7cMn9oSLPdWQWzIVGpZzP2NO7RL045Hj4NqZUgCr2FtjXizIxkFdg9o9YUESVbtN2YCP3
 T5M6AbRHpNJq0GqwzqVs5QhlnsvcURwiAaIWSot9V0xaTSTbjH/aBGSdok2dMmdRjVECzICcEZO
 dXsI2AJPpOVi+oCpsXJnhS+eP9USW3Xg1CgEq5xdGeEW+pbkiYTDmRpmcUhy/SK+YN39rGMay3C
 8bTsHWDEe5djcgpthxhOt4rOVStSuFA5xmpAyhLu1ZtBQ7/BC9quSfzOvSHaABB0i4pu06YqB4w
 YvjeOlAcnvOcj3BxiEJ0m2c7QuyVFKfhBhHaXQ2gYg0SWaz91+AbY=
X-Received: by 2002:a05:6820:1886:b0:71b:3f51:85 with SMTP id
 006d021491bc7-725d6484294mr2645043eaf.72.1797555781129; 
 Thu, 17 Dec 2026 17:03:01 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506bca08b7asm9135443fac.15.2026.12.17.17.02.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 17:03:00 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: "Kumar, Udit" <u-kumar1@ti.com>, Anshul Dalal <anshuld@ti.com>, 
 Peng Fan <peng.fan@nxp.com>, 
 Kumara Bhimeswararao Matsa <bhimesh.matsa@gmail.com>, 
 u-boot@lists.u-boot-project.org, Francesco Valla <francesco@valla.it>
Cc: Jaehoon Chung <jh80.chung@samsung.com>, 
 Johan Jonker <jbx6244@gmail.com>, Joy Zou <joy.zou@nxp.com>, 
 Raymond Mao <raymond.mao@riscstar.com>, Vincent Jardin <vjardin@free.fr>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Nishanth Menon <nm@ti.com>, 
 Robert Nelson <robertcnelson@gmail.com>
In-Reply-To: <20261122-tsp65219-spl-configs-v1-0-20492ba3f1e9@valla.it>
References: <20261122-tsp65219-spl-configs-v1-0-20492ba3f1e9@valla.it>
Subject: Re: [PATCH 0/2] Exclude TPS65219 drivers from SPL by default
Message-Id: <179755577953.1271981.2914380038392917034.b4-ty@konsulko.com>
Date: Thu, 17 Dec 2026 19:02:59 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 22 Nov 2026 23:11:35 +0100, Francesco Valla wrote:

> this small patch series fixes a boot hang observed on the BeagleY-AI and
> that also affects (at least theoretically, as I don't have one) the
> PocketBeagle 2. The hang is a direct (albeit unwanted) consequence of
> commit 607d45d1e3b3 ("power: pmic: tps65219: fail if regulators node is
> missing"), after which the "regulators" DT sub-node of the TPS65219 PMIC
> became mandatory. All platforms that lack the bootph-all on such node but
> have the driver built-in hang at SPL startup; if early debug is enabled,
> the following message can be observed:
> 
> [...]

Applied to u-boot/next, thanks!

[1/2] drivers: power: add SPL_ config options for TPS65219 and its regulators
      commit: ed716965d5eb8a822bd288153c3b51e904449730
[2/2] arm: dts: k3-am625-beagleplay: drop bootph-all tags for regulators
      commit: 2084b47a2da93cb83b9cbb2bc5a209a0b76339a2
-- 
Tom


