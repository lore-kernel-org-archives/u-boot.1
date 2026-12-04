Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB48606A33D
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 14:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cUZ9rHh9;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=d7mcrMDU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AED3D40E04;
	Fri,  4 Dec 2026 14:31:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BWAaN5uoAtIS; Fri,  4 Dec 2026 14:31:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0717A40E5B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796394693;
	b=WEITY3lUr3m5zLidPUhOhhgUAOYIFkBVqMyM41GJd89q4L2t3xQz3g7Idz91+yiVJBwd
	 8ZK9+wdgCs9uMNlJNy8QyYD6nF/2KurNChOJtvsbkqhmZoQ3Q2n5NvW5zxR6FHhIbYo0M
	 BSrxCdWeZdEvCcxeJHYXPyC6gScJHGem3CWx9bkiEWmTcNaXmcE1A/u0nJ5wCd/osspcr
	 Z/+DVXmrpNJeh/htzXI4iDTYFEssom1H8npN/wmo4/QfRQlG81dMjcsz4xjBRW5RetmEV
	 /t+mpsC8ww4D8ma2LXZaCwwCeJtDDET7aWwuTJTP/Hbe+clShkKDAWBa+VIpWUrM2mA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796394693;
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
	bh=AHawAL+h6BOPOGcXynUx/NCEwGao5SEgxCXJS7bwl1U=;
	b=lQmWK934djoxVEh3VS0NG25KhkqN70TbwP8+YMh1wn73P3PBQ3fIqaGAejXP6XuN8U6p
	 UMP9vVnJWLX3lA+pXTPNEciE02PTuCozwjwepRT2DYrJiChAYKrCJlOm3bBjTiqsaTwye
	 PGp4UKWdKsbNiNTpE3RMXfwJg/r+bI7/xeP/5NbzU+QqMmk9nRlRK1+INABgTyTljiapj
	 jblwFRgDhIp/PhsAOJyYeSrBtBcJVZ7xyJSeieCHxD/4vtgBKFdPeA9fnNeSUPUzWD8PN
	 8mcVrmeGab4Zsxd5SEqwy7OkxcrnXFebi1bapd2GFmpSqWwPa/QEYrdWsCnFvO+151Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=d7mcrMDU;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796394693;
	bh=AHawAL+h6BOPOGcXynUx/NCEwGao5SEgxCXJS7bwl1U=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cUZ9rHh9O6zBTTCXGb7j7iHFGAmU2zNnEAx3e+rmyEYry0joJ2uFQjoZPMPLQ+A8Q
	 ijYzIZssu/wrdJFrKPNpIyopQPVr8pgAF0ngOfXxKZTj2iF07P0vpdrDftd7AjniwC
	 VoBAILtCi1GPs67wvVZHs9oWIS90bLA1VsA4uuxMLUmnc312FaEv56ZjqOmVqS2rPK
	 GJTcC9G7TK/XEgSZY8Sh9GLAhLyDvgxemloJKrFgBlarfMiRnMyQaNYyZQ2D4+J8pM
	 wDgWr0z5w3cGJ15rrsy+LKwb4xAYZTHZggZzTLFYVFVsbXk9LarwOm3+jPbD4fzmOw
	 QmugSi5KYtiww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0717A40E5B;
	Fri,  4 Dec 2026 14:31:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 12C14932
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0F60240E5B
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qNr6p-poqgsP for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 14:31:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 30C0040E04
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=d7mcrMDU
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 30C0040E04
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:27 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so645839f8f.2
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 06:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796394685; x=1796999485;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=AHawAL+h6BOPOGcXynUx/NCEwGao5SEgxCXJS7bwl1U=;
 b=d7mcrMDUH+wdBD16FxhnAkOGuWkAE1WIXmNoi5zsEpK/wtHLnbzkbPXFnrr8dpBBPD
 7hQzCVftxEHvBxN+X5ov97mESuLFsb5IgZg9fS0oa7QQWF+XfaLEV8yK288NgVwLAh8k
 I3QtgEfqTk8iYeLzM/caK6o3WBT7vNeSV1TCGNBEWSOaXnJ2AsFYm7/hLKQKmk7C3/hJ
 2Pw2yqjdp+t6iYT3cRgrfJj8xFVryJ0S0F/P3nn0NrDRPBRx3pAtiCKRpHSBimhlA++v
 uMWzBNkfyjBtReEplD7kJy04M/vIzQu6t5BEdpuUU/okIA+IiQ38Db+cfoLZK7C5kHAt
 QTGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796394685; x=1796999485;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AHawAL+h6BOPOGcXynUx/NCEwGao5SEgxCXJS7bwl1U=;
 b=0bnc7C3P+7UPtxxq9WKram/XwWfDS+nAYXns+uGpC7UVxnRKfr8otYAGDsxBSaF4jR
 JdPdQG3awJ2fGWtcS/N6AEKl21yyYOrNFpDpzibepHmTAGq17sfLE9SM1sp2Dvo0hVAw
 eJnaMyAdG8syWUj7rpULD2qt+F7LaG6nDAQTCbR2amZt2W/9+Ms2X3bDscA/PgS4gCf6
 t7LTo/Zb7DJ5Fi7Ega/uDr4px34v3tXqnnud8zpD89ubsgt0X8yvbCrlunRet4nhjWaJ
 mDPaWdEp5fABVIHSRLcc6qE2uXBWStY9iJv3/lKwl7rhVzt+yUE3RgYpnYNuM/lP5nr0
 VW6A==
X-Forwarded-Encrypted: i=1;
 AL+hErFyhRdIeDs9+pZNmfvFzXrlGVsr8s8+PZfE+k7IZMyfBd1hfS9GE/8TDZtRLWo4jDLjYkyWvP4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFI3ucSX5i2ON7czEt7nJWeFg8Qoplt/chSixlCegElQefahvkz
 6Q11u92hvox+lWbKuBzodz47AmYoKCaGlX4tZGVT3SyAxHtLQAt1Wrip1qSgBqdfVVc=
X-Gm-Gg: AZFdTZdlLBpkAT2Ox/DGGVL2Z3vI6ClW43WP0qfsyUYjT7b+72Y0vfBuJGfA3RY2Si9
 EnwyiCBYw1UgKkEiB8FSI3pvjIWGJDvsLK8+X0f/wkxZyJTbzJG5AFvoMP460wTGhakJJ64WIvf
 4MqHAQ1V4p74X+YRXA1+LwxcE7V+qlYb4TsP0yg8YJCqD6nocBvgGMEMEa5MPpF1V2DGvM4+ve3
 gQ2xJILQZPRDUNYP8w+LL1HR61b+bjw/QNdbvOXEsamaj9SFQ39A/ptSxmHOdxlQqpwCrYcBDuB
 Fe6Z6adJQ1Mf+cMQXouTDB7A/wIxGWlfm3KmQy8WWKwNR1F9c6p4FVXlaXlbhb2st63TbpRwKQS
 8qYZ9Ujo2eA4fGDXXWvRvXgbSbT+2I2w0sWcWt8ED5GfPaHrLDfjPf34+A+oq4Ohqxn0yUvekAA
 WZ41YMxg0u/QzN8hmo2c8IDOonZ4HRtBU5O8fY55oyebffSgDs0SabGjPMbDzjoaLVKM2d568iQ
 UhZV6/pNIBXzNz+2hWbEavBc4Z+wfIAlEjggVMzLcj82ZJltJR8WDLEeJ16FqwLAmanv7sGOMcj
 JW4IicEzaci4mYG63UcMbLE7bUQqJI6BKRi8EGUHiZ9DeuLRDMjo
X-Received: by 2002:a05:6000:299c:10b0:4ce:4963:cbe3 with SMTP id
 ffacd0b85a97d-4d1e9b208camr3636863f8f.17.1796394685353; 
 Fri, 04 Dec 2026 06:31:25 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad3a5sm7037333f8f.9.2026.12.04.06.31.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:31:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 02/11] net: fastboot: pass complete UDP packets to
 transport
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
In-Reply-To: <20261201-submit-lwip-fastboot-v1-v3-2-bcde28f6d2f2@gmail.com>
References: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
 <20261201-submit-lwip-fastboot-v1-v3-2-bcde28f6d2f2@gmail.com>
Date: Fri, 04 Dec 2026 15:31:18 +0100
Message-Id: <179639467886.4144025.4651475725334009838.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796394680; l=561;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=1f6o6c5axI89lf6Qsn2w0+MvvWai0vGeHIA1N9DsM/s=;
 b=NyKZ7LC2CpUXHoJgsgvd4dpejMEzuQfSkNuQHy/PBIt18aP/fk3UxN8JAqiC4LZ9/xpZ8xQWd
 lMHzRAt8CfdDmvyyOaC3qYRKXMjW7fpuhbOpX4aJhSiJAbelCRMZIFs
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 14:32:43 -0700, James Hilliard <james.hilliard1@gmail.com> wrote:
> The UDP protocol engine currently builds packets in the legacy stack's TX
> buffer. Move packet construction into the shared engine and pass complete
> packets to a transport output hook so the engine can also run over lwIP.
> 
> Keep legacy transport behavior unchanged while making packet output
> independent of the network stack's buffer.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
