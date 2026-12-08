Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0DF606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 23:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TQlio1l+;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EG+P8eWb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A930C60B10;
	Tue,  8 Dec 2026 23:13:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1_FrUmi0IpgB; Tue,  8 Dec 2026 23:13:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B49FD60B21
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796771600;
	b=bzNo0ouUnAL3VsVm4St+pYC+YBOAnmEVKxy47PNLt6pxVkiCabTSyC2o1Pwz1A+KfurK
	 icwzvrzNxZb8zjILw3+v4YQ40zF0o4YCX3SKfIiOrurhWA78QHHD3AEZOtA/aFTPqTH0W
	 rNRLLODqRZsIu9m4bTH/e7ZVPXpmJ4cFG4KVc6wHkSrVhV5f5Z22EKTabkcy2AvmBIbwh
	 J/udWp/F5hsIkcBn2VKMuji/hN86XrkZXrxkbUyt4mTqhX0XCUw4ZyJzz6sP5kzLUfstD
	 dzMZv47p1+C2X/lAqP2VK4qJyo+FUlf4FknRXAPBVViKwrgNaQtZQV3PwuwS1yHzNuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796771600;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=4NxfDhrlgEyj03X9isdBJqSs1tWDwnglcMQlqTzwBxI=;
	b=cRpkCqX+3TBWmAPmrYdaJamqbauK8bHlXuC4RAGqqXGxMH7VMMyQuUUkEKtBcv6fPNVn
	 T0txaFSosJxNeekPiCAVUvonysZEluqd+4LekBt7L0RWeJk8NlHebI/nwctOFT7QLXL6J
	 7KWcxnnGPiGEUKIKOwzImzQmnIc5QtMFVAUn0AWElC56THbXAwJcHpF4e9/0jgWBW0HE2
	 p6FBt6Z+oKhCHvKWbna2qoqUCDPmJ7SJENEAjk0vmV97EERc0CXYmmdbOLOcL+26oTs6c
	 7CAYWo1Mkk9Ty6mdLxV6rkfeHHITqLz2mZ+G6qDiTGuPFQb+X0XpcndG5x+cW+jrtUA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796771600;
	bh=4NxfDhrlgEyj03X9isdBJqSs1tWDwnglcMQlqTzwBxI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TQlio1l+fSrUifTr+tIkNMVnasAHK9XZwQho4SzB7fvgSl2WVctT8QAirccHCtH+e
	 l7KI8Rs+PzW9s7kNmU6XuFGTlKZramgtSXpe41fnUMyBhcgETvmaX0D5NYD2Yql8nN
	 WZpdcH72PdBqmmux9/R4AOSUbgMSPcl5D3s/AunIHKQr96BGdbDUC+Z0+HiJE04gPc
	 BJ31+zcHLLGp5wCZC2+QBKG509qHX199lQ2WQnQU4VbUSXi++ZyD2g9gop9547I9QE
	 g/xcoHHHJexHjhIXztncUYpRAuKdap7wRgqFZeudETbV3c/g0YC7N2YQZGds0TktVS
	 tNS+9NFajQP3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B49FD60B21;
	Tue,  8 Dec 2026 23:13:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id F40DB7AA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D1AD240A76
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mTAhNSK6OwL7 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 23:13:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BA1B0409F1
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2f; helo=mail-oo1-xc2f.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=EG+P8eWb
Received: from mail-oo1-xc2f.google.com (mail-oo1-xc2f.google.com
 [IPv6:2607:f8b0:4864:20::c2f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BA1B0409F1
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:15 +0000 (UTC)
Received: by mail-oo1-xc2f.google.com with SMTP id
 006d021491bc7-71ad099391dso124290eaf.3
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 15:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796771594; x=1797376394;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4NxfDhrlgEyj03X9isdBJqSs1tWDwnglcMQlqTzwBxI=;
 b=EG+P8eWbAWe5APYHMd1HfpGKrjSxSjQeIC3TOjsiHsMslX43JBomN6m9LAIFZcgifN
 GIAPZ+gsBKlOZPwLACve3sQa5cehPooQKobIPNRyPmkZGf6frwyp6GD7OVtdax7mLGXz
 euKaLS3zELfLI66tLN8zYABz0F7GKphu6vqf7LX4Rc8bRAnjA9Veapw1BXCMbL6XHkkd
 M/pVbiVW/ISXm73RRFnZIv2kyNe4O+itAiFMTiwnaEa1YAR1eh/bcYVkNQAtchp9Krx1
 6NRucmIUiQrmZJx21J1Ve3BfJtAhSm7/Hh8JJsAVo7cGs7BAytsy4GSLDrUXjUHubJ23
 pZYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771594; x=1797376394;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4NxfDhrlgEyj03X9isdBJqSs1tWDwnglcMQlqTzwBxI=;
 b=Cglwlv+pXmbFZgbF4y5fuzRNqIRA2V5LMA3v60uts9eDsyG5l6FCzJ3W7OD7Yj7aa1
 q6Y6MVtX5BUZerZd+WzKvwJU664JnWBLK2GNUU1heWBtkLnTL0Paw/cXAmCe7k9POnEd
 3RzbETl/R/nTkXs09amVONu4wFdXpbZYh5q88qHVpYakwDerEficgmG1+K2VK8OD5cZ3
 5Z+aWwGMnSiC+L96o5l223Zxv5iwN9XAF0aSjhUS2bEo7tyZDGt/eebvEO1reZzlLw4o
 sTUYY/y95gizSj7dJaB+6fuyyNUzwiaP/jEPha7JE8JLTjocRn8dv11oCcJGzkjmScdu
 rAaw==
X-Gm-Message-State: APuU4Z93D7ZDoVH7DQzFRAItgIl1xUv7kQFUKt8EwXLf01KM3ISVk6aX
 yk4d98yiZPlyEpZJzsP/SBmnKhDJBBb/yblubAOla5Xxh7dqhhyQRnnSBAqw8MWt3lVvcUQUtXU
 /xqd3
X-Gm-Gg: AZFdTZdQKRuRx7qqrVPKKuNqwW2sQAT/rlQSThT7iM54j/CcOU9FKi2nqjuMPfQAHfn
 SoMxBvOvgt6dOJNBYksTMyefUYW3/4z12906bw/U051KMkuIs0KMSLch5UQrnghmHJHcT+8ELuH
 u/tLBJqFrCmcISShvncw3UvSBAOquEoJlaq2Tn8JMJQ15TbroQU6yY8ftbE6Ucqmj7koN2uOdrQ
 tItJSwqSog/IU0EOi4l0z92i8lMYG5h7IykbWj3xS4Uyt1L0h7XXDarw4SgpT49Bsc2qEQC4IQH
 bGAjt4bi5Yz02dDBDPv0+qBK+tTcSSgIpcArhsqdveI+Kz2kaSz/9kNPYmBmNK3tE0ab3emLBIM
 3bx6lgrsfZn6JXUZ0S5bqzMECCy+eBUNt3zzxfBYIJAv9rbBUiqfWJIcFp6p2Lh7R5llUv4seNl
 ep0cAB3lzSSs0blDIu0juw2tTurmzdJXvNOx7E183DAHxeQQcH7+DyzLy2uBY0lgizKlYXsAgC2
 H82CgKB+lUUNXacc/YYGhblmiwpnpzkZT/bq8cHOWVLfwHY4bh4MLcUxU0CfcYv3wgvPXmZBliD
 3DU6ESSh9D+7IYFZdZLE4Xym4IDUQvCJoA==
X-Received: by 2002:a05:6820:a286:10b0:71b:7f8a:be6a with SMTP id
 006d021491bc7-71c29baf60fmr596549eaf.19.1796771594477; 
 Tue, 08 Dec 2026 15:13:14 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c2ace1038sm768747eaf.14.2026.12.08.15.13.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:13:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 10/14] test: Pass location of built tools to binman
 code coverage test
From: David Lechner <dlechner@baylibre.com>
To: Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: u-boot@lists.u-boot-project.org, 
 Kory Maincent <kory.maincent@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Tom Rini <trini@konsulko.com>, Anshul Dalal <anshuld@ti.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>, Yao Zi <me@ziyao.cc>, 
 Michal Simek <michal.simek@amd.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261204-qcheck_fix-v4-10-3cdf2e164297@linaro.org>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
 <20261204-qcheck_fix-v4-10-3cdf2e164297@linaro.org>
Date: Tue, 08 Dec 2026 17:12:04 -0600
Message-Id: <179677152462.2112139.14653227802538410870.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=668; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=UoCr3ZsbWWd0vng6ulRMCsLv5heRCyt8mV/a9Bshl2c=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrGI7jTaMivwr67btzoQ/95Z2kcFiuSj3hW+r5b
 Rytjxut2KKJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxiO4xYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/APuoH/1RAV5l3y2nKekJIVjNsPFBQEEbFDLyxs3gF+SH
 3CU851OzkrceDF5QlrmL3HS3Q4A83c4/CIj3jSFb5nWAHkNHvrMiB4x7sOOQlF7DPkWxHyj8AkT
 3u0mM44ChGQJ6w4NjamYc4qaHqjFdQkcnSxvo1v5+cLDSKMy4YHa+WRA3zAkKWNRYJj2p96S2Jj
 3mdZsEYtIS/BIl4a1Lp36ZcKlXjNKlUGgRvCPTGlueV8BEZkVwaXiHH7GNpQe7XIZduUCQ/ghVn
 VLSOV3Ojp1+yrLbdN77LIyfq5lTuYxvyw54JQ5ajCbcQ6Gj7jr79yosaNt9n3glVURqTTy1yC1z
 03/0=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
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

On Fri, 04 Dec 2026 18:13:45 +0000, Andrew Goodbody <andrew.goodbody@linaro.org> wrote:
> When running binman for code coverage tests and invoked by 'make tcheck'
> some tests can fail if they use system installed versions of tools
> instead of ones built from the tree under test. Use the toolpath option to
> point at the locally built tools so that these built versions are chosen
> before system ones and to match the prior invocation of binman. Drop the
> change to PATH which did not work as it put the TOOLS_DIR at the end not
> the start.
> 
> [...]

Reviewed-by: David Lechner <dlechner@baylibre.com>

-- 
David Lechner <dlechner@baylibre.com>
