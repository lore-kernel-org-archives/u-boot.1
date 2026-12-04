Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D113606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 14:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AndeTd03;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nLxXDuMj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7780E40ECE;
	Fri,  4 Dec 2026 14:31:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MDKl04O6ckAv; Fri,  4 Dec 2026 14:31:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C7AF640EC7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796394711;
	b=aL9v6a2SOjnkMU71Bmgts4v2Cprbg/Xz5lxx0dvktMdIPRh7VIPiZE/CrQJy5O9sZhxg
	 QdrnIykYge4R8nY5z9irEJ5ySoohy3r+wfYu5rcF9H+gHOTpQPgsDQS3/C7Rr01qDWact
	 4ptNVC69kieh1S5mZbbbN79OWngvSuTa+Q5++AQqu0WtVry6Xpj+/ycIY1l4rKeP1Vl3K
	 19tyyK3mO5MCv2+P7lv+Dpm19aAe+XeNO3Ow9a+QxoaomBauxB7YHHBLU6buZ9wzHuQDB
	 uhtOJkeuNFkZuDEJAcufWaI37VuWZkQZR9JjkCL8XQU1lpSLnVWwR/0q89Iep7kzuzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796394711;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=iYzid3jCF2IxTZ8qXjcnEqZKHD1SD5OGcxfdsYbM9GQ=;
	b=LfNsYl2fRbL2Y7xpIT5ehUparg5fYzJTLXRjb0d/xycLvl5/BJtSoX5ycjUk2HAu41DF
	 ghNbR7xf7vUVDmrOhLnOgTzs8WjixETVq1e4hYjRxSaBJLsfDpiN75mnNLhjOyl/cEOKd
	 LXX9o65IPjqBky5HWqZzSKaJj2ZTqj7YBXgloeFArM3e6AkRe4l9+TS+UjUb8pMBcx0nr
	 XCF8J6UF+Lf63LMBz8F/fetWxmDQLxv+O5EeGH5Wbfm0odErdupgsvvWTotGKZkFtefS9
	 Y9DVsTMCnIXsPEjpSO7z7zlCp4mC0kRhm8ugGbe0c+okUGpKGFZPpOORxHO/DISHU5A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796394710;
	bh=iYzid3jCF2IxTZ8qXjcnEqZKHD1SD5OGcxfdsYbM9GQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AndeTd031oluD6Fbojg7y3OVFhiURk+hw1jzh8+RXhxm3+XiG6qeJWFGWvIxY+bXN
	 rwIxasgQ6ms0qw3AyqUNci8EvbG2z9WqGbZU0/hUQ4psuJ+d8lGM7phGv/dtwMYu8S
	 uP0DQiflOCn3mZgHnaVquB8pyf/f3uGKnMNrsj4MEBOEtjZtNdXYjj+75czq+2Gc+D
	 Zk985ZU0FyhLoezxvXfZi2mht92lLDULB9tgJfGjPyM2FffWMg3zpgE99MJr0biq4Q
	 9lSTBo5G7HR7vmatJ6abTGjLJ1oSm4703hKmF9bObLeXP2EfmGj3YTmEVpSUWEXXbJ
	 A3JLNgQ08NciQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C7AF640EC7;
	Fri,  4 Dec 2026 14:31:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 53627E0
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 397F985F40
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qISWqUXHuoPv for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 14:31:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 515BF846AC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=nLxXDuMj
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 515BF846AC
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:36 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so879967f8f.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 06:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796394695; x=1796999495;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=iYzid3jCF2IxTZ8qXjcnEqZKHD1SD5OGcxfdsYbM9GQ=;
 b=nLxXDuMjNAogAZMIfsqUL1GsaCkkBr9G88RUVLhIVdYBIeUOhyQGPojJM9kc6OVIlL
 5CbBylzs79OBsyyZDFk9TYsBJJSk3IspSYp0VgYcATFQKKdcruU/x4bRSilJqqlY1yLr
 eoxEn1Cd86tfyLC/AijLw36O7s+e3LhsLi1WhCiSkZ0dYxMVHpjDBkwjnTtv+5Pz8huL
 E3wRwtRsW28fvaFUS5qErcdYqwzo9528PGzv81ohmkhNNMWyC2KLH0OTvhO8h6MTEaOq
 rLK6stXCd6rSJy5lttTX1ulJprMsULAgQf0LWG4btBn/zUfgBzk9f7Y9bobllMhrkKTI
 ZQJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796394695; x=1796999495;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iYzid3jCF2IxTZ8qXjcnEqZKHD1SD5OGcxfdsYbM9GQ=;
 b=041cN44fXGk4Oy51d8TO7TwTYqH5lNzgYPMI9BDrPqgDBTT5VxS6RzUANipU0XROym
 HSTR9IU5GzyXDDF9Q8MiHUML++FKGmWgKSFJbniPKHB2y1MZpW4HA5CO9iv2KXq/vB62
 jRqBGZUbjOpyQLYS8vxMUS2QUOYcDcpJQmMxaNN9R3FH/nXp1VA24MgcedepZFZ9lqcz
 bJHNW27SN5xKJsQGbT0nE4jik/stUSbwnPxmyNKSmr97m+v8GGHGoEO+dyuiyLsUlU6Y
 g8+9trkenlTNRVoSzvtUzfzHCBtzDSdixOY5YKe2WLHgfjVoXqw0UajA495PznvBczlo
 aorQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFaD4NdpKrVgCSWHopILAH+CqiUk5FyAlJB+0l3eaIUY70Ve2zLNJSZaWS6mbFYEUXxGu007as=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGXfNRv9lzJWM9hpmtGlUfIpVSQz0JUIrZ3+P/vvVq6qIvayId7
 HVm8S8NUKzoNQIV+B0sbRenck+tILIQxA83NgBZq3nnjhjLUTfmsfHyUcJYJlKd5NJY=
X-Gm-Gg: AZFdTZdj7v1A/Y3biuIXNuvDKjf3BBnIEia7byayJ6Wb5IyFpsBAxOTUwWfedHeV5LO
 NJRmGu74lagbP7fhIvjrtEPA1AICC7rNLgxqCD5p75gA7tdiAN2+3lrLfvQ76osNbTuqA+dvxSP
 gr8edD0NNLfSYXuT7zyHvrlVqO3pc1lmkTfgxK6X2gwn9ZUW29NyIipmBjsYyMZXYbFf1lgV/ua
 dVMhf7mr7C8yMIq66+nkXJDcTCgL4aRUOWoz3/ZkKtxGQeXjNKUJDIAOaGXEnyYs+SI89rz7MYB
 M23H8/++Y8FeNz+q9oUdWhud5bGbyaqeVhuioZSzcKcvzCl+35EDWIDsk2lYZ6vz2nGuIC1K6X5
 PekpIArMCn0DPSzxc5KuBmp2MEuweJi6YX65wMSliTPlv/lnH/CnAj7CZaMxN/kh5eYJcUjQaYe
 Nf9+BJREkC28Ul1oVamaXG4luWpD7s4ARoqc61XxeuIaypLlkBlmij2MpByouUod+QMnxjgvDY6
 m06ofJAKEhepGBTVSfJ6AtM7+8po3BQ2tCDjcesjSd5sxcYF8ldtydGcX0QlWEqRxt8S4m5rZ2y
 BakKjm9JYwTZt+7usv9salZLVtIPYm2EBan8VB0o2qoGassfMcG7
X-Received: by 2002:a05:6000:29ca:b0:4cd:b144:5cfc with SMTP id
 ffacd0b85a97d-4d1ea1d5f47mr3387482f8f.33.1796394694793; 
 Fri, 04 Dec 2026 06:31:34 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad3a5sm7037333f8f.9.2026.12.04.06.31.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:31:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 11/11] test: dm: exercise Fastboot TCP framing and
 lwIP listener startup
From: Guillaume La Roque <glaroque@baylibre.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org, Guillaume La Roque <glaroque@baylibre.com>, 
 Tom Rini <trini@konsulko.com>, Quentin Schulz <quentin.schulz@cherry.de>, 
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>, 
 Kuan-Wei Chiu <visitorckw@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Mingtian Li <limingtian@email.szu.edu.cn>, 
 Mateusz Furdyna <mateusz.furdyna@nokia.com>, 
 Casey Connolly <casey.connolly@linaro.org>, Sam Day <me@samcday.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>, 
 Julien Masson <jmasson@baylibre.com>
In-Reply-To: <20261201-submit-lwip-fastboot-v1-v3-11-bcde28f6d2f2@gmail.com>
References: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
 <20261201-submit-lwip-fastboot-v1-v3-11-bcde28f6d2f2@gmail.com>
Date: Fri, 04 Dec 2026 15:31:18 +0100
Message-Id: <179639467892.4144025.17398196022068761336.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796394680; l=645;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=yWtnb3d3DprSqTQDzbsp++dBxrvgERHUR2FC30nDCbY=;
 b=E+ypmCMVRIpQFu9f6xiCyqMvLUBxBufDmHvRc6+c4yBj8vPpyjsJ+P1CvjS1iBw4o8iy5r10U
 rLVzKetQepABwkR58Ksgf8mBqIWa6GmJq0DFp+MFAvM1dWzzWKerxsq
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 14:32:52 -0700, James Hilliard <james.hilliard1@gmail.com> wrote:
> Feed the lwIP TCP parser streams split across segments. Verify that a
> rejected oversized command can be followed by a normal command on the
> same connection. Cover command lengths at the local buffer boundary and
> protocol limit, along with empty frames inside downloads.
> 
> Start each enabled network Fastboot command on a fresh interface and
> check that both its link-local and configured IPv6 addresses are present.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
