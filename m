Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFFA606A332
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FeFGoKYb;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s20TvNpK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9C2B783B43;
	Fri,  4 Dec 2026 18:14:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V5lLWjg97APF; Fri,  4 Dec 2026 18:14:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E5B5283AE0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796408046;
	b=nfYx8BWCWuHWGGSbtYaDm2JUTH8cnSmYd4AG/B/DXPy/NhUa2ch1R+DI0o94dnC+90Su
	 nmc6cI71lQ71rq7APvbImJhCODChaslIinofElWgW0M3GZ8rqsE79XM91/g4hnPLfDBtw
	 lPFUStD1oXxqXahQS1v+42GNfvEt1hafISxFaxL1VF/ntt+N59/v1lcBU4JVNeZpzDK6q
	 UWKhjFNDkxP9n0xzOQTPq8mJhQjvRVRYZvWUaek87dcUloFIJ5YrlqAagCSuzZmfRp+pq
	 olDHlsY/6Kj48mFAuGZll5hlDMZ7+hV+pmZ2pi55oThIvf+A/lGkTmGiapv+tUTYaBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796408046;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=vhU4eO4GCjuzrS/FY+MV++1gP5vrm+bjqwyDMwUOQTw=;
	b=STV5ajdCxP6YWBWRgH6vxZw21qsqpOEXZMV2IO3qPum8ysVXMEFBFZGzKI4vWv4Pmy+p
	 D+QeW0KBPhQGdXxzKcjjl3YcTm9pW+Y3V/XBp8jPcQd0kJuR+o4pEmG0yuEVQu6GSbSBr
	 PJA6lSjnB7QleuYHCw7ruX9qBATboHGiJPYTxCAzLvv2Qzac1/Vh5pi11riPcHWx3Crou
	 0nBgJwkSLMqZZRddBd83KJErYU1huOOmYn91eHwz+RWFHkRKaTbJswstLB+JwdHLhCXV6
	 vA0Oh7svtypNHJIm5NGHSmOy+G+nIDa4owTLLeRoHnhfd/Hn+etVMzCO2TQexZpmAOw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796408046;
	bh=vhU4eO4GCjuzrS/FY+MV++1gP5vrm+bjqwyDMwUOQTw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FeFGoKYbef35yZBg++A6/WkiFH9Ky0CC5VuhQL20+XjCd2AXftsuRR5YldNbXKd+W
	 xw6ZJ9Z+1dhVv7W9B0I2s3Wf+BOit52XKOL31DIz5bt8tlAl8nEUrXB6c2sJlGahmR
	 LDMiNeIieCaM7cETzUhSb4hOKhBVLRw0NJfN5OFJn9fQwRD6oukzMeXQWOJlvA03va
	 g5D1U5X1+UmT7T8jfSiFJaC14+MnkRcN8bpIhr4PU9RqQHV+e7o5is57FA/NOsVFoD
	 FBE61u6ytupXoIt7vXSCMtDhz4O8aCQ9+AQeEiba64RbrL11k0nPogavb2he7hpmlR
	 fUA8YzhdR7osA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E5B5283AE0;
	Fri,  4 Dec 2026 18:14:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 86C309BA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:13:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6D16240E09
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:13:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ut-soJjq16eP for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 18:13:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6AFA040DF6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=andrew.goodbody@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=s20TvNpK
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6AFA040DF6
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:13:55 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so1368532f8f.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 10:13:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796408034; x=1797012834;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vhU4eO4GCjuzrS/FY+MV++1gP5vrm+bjqwyDMwUOQTw=;
 b=s20TvNpKrSLkOznt4mvBVhhLQ0HiPRivGqemybgy6FI5kYbc4XWWJNVA3V4NGwJeJq
 39+uzaJ65xmzgC+pPNieLRuFxlUrI6xTOVwDmfTszijD89jQRpNZgO89myN9SUlmtxRz
 3vlaF9yFQSox7gSwetLXry16htFIackelcJl2Yn+L30Al8AzodGL/fNKI+/N2+5tbgYm
 p1e2iYb3ulQplm9P3HN0ixCRJfQ/bcVn5QzdWCg/nHyjOZiF5hdAqZxR+KsQH5jzgybw
 PQtm7yiWAOdFGn3cm1bRsY52F3INrdq0kp18U4S0hWtyQSHaevu6JVY1cJzPKUA6f9IW
 3eSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796408034; x=1797012834;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vhU4eO4GCjuzrS/FY+MV++1gP5vrm+bjqwyDMwUOQTw=;
 b=1a5l/hptQI8Vt5TQWn6WC2tzplDHrR3ypSkfO+NLtDQmvRhIqOMhJ0zDweOEKuGMxl
 ICIn8HClwzaJM6HLgQZbTpK1+yLJYhH18rFNWIcXbMr1f/BdCR7vgIYC0H9v41OmznH8
 JJpdcTQpLkfQ4YMdqyYf7nqdKuH/8YDiY6a8q+QDddCVElh5w2kGIkKhM7K2aZ08+1AN
 WCsOwZnUw/6Ue5V5w+fUI2Ff1WYpnDq0JZQKWoWfX6DmIBAHFnfbr3TBs0L4PfetmqU+
 iBgabmUcdmNoQBQ4I47fRhYN24wPMUuyj6kubRZcpzPu91hiUeMCmo7xGFKi+u9hbjRC
 gjMg==
X-Gm-Message-State: APuU4Z/c93omdWGO4JAeB5D0R8GLMhKs4Ac4yi8tUTCCgoINg6z8QfeO
 w9sZ7jALKfZC8akjEowMv8t5p50TcbWdBxKYohp5IUURe21K5vGi9ObdDicKy1caGhM=
X-Gm-Gg: AZFdTZdZPQkGHMNeZpB5eBkrRXhg9GOi9KwRZB5GW3/m/PySkOrqN9zKopiucqRrCx+
 mZzfJSps8A2cN2ZcZZgjFrw03pNmIRWjAMr1NtGaC/iP7NcPArhFEfXMlXC7l9luYFabD9eDBAm
 DWT4uk7BqTPeUj+yBikiM8ZM3wqgTNjIEpAxTiErosRohH0oXJNa4d1fxELmBt3+w1/rqRB9gML
 R2in7J/dGFM0D7Acob7zJJ83o1iaxQItwnFMfsNge/gcq1js6G0SeHr0Kfs1QafGelA+NtGNbct
 hab9WepUjUOe987jBRzpUSo1IR4dv2yNoy5ss3bBLViDcBI28iq1M4gaRj1w7hG7jFuqJPrmC83
 sc9iwuM7IqyhJ0aBPeUxtzH0vINM7TQ2MX/8izI0NlAEF0DevHfl+06y7X3bmXymmdBmHzCUOCr
 BuO+A794sBMZ8nbg12R67paoBQ5CSGbl21dAw/v+1iqhp23T0xI4xoY2GaPDH1QFRyrumzKeTSH
 owiAtsIzivNmEsTsCaJPh3MYoC4Re8uGTcXiHrc8LqGoXgm+qBhSVlZ3Uc5KO3sJOO+IyAtUHLC
 cca7gnhKR4jDUGnTZ+j7wBsD4O+YYCL9Q3GnyuingudJe62F
X-Received: by 2002:a05:600c:4102:b0:4bb:b850:15ba with SMTP id
 5b1f17b1804b1-4bbe19f2a26mr84020725e9.11.1796408033651; 
 Fri, 04 Dec 2026 10:13:53 -0800 (PST)
Received: from artemis3.elfringham ([2a0a:ef40:ee3:3401:7071:3a81:cc99:9c2c])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm6915361f8f.53.2026.12.04.10.13.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 10:13:53 -0800 (PST)
From: Andrew Goodbody <andrew.goodbody@linaro.org>
Date: Fri, 04 Dec 2026 18:13:45 +0000
Subject: [PATCH v4 10/14] test: Pass location of built tools to binman code
 coverage test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-qcheck_fix-v4-10-3cdf2e164297@linaro.org>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
In-Reply-To: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
To: u-boot@lists.u-boot-project.org, 
 Kory Maincent <kory.maincent@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Andrew Goodbody <andrew.goodbody@linaro.org>, 
 Tom Rini <trini@konsulko.com>, Anshul Dalal <anshuld@ti.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>, Yao Zi <me@ziyao.cc>, 
 Michal Simek <michal.simek@amd.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>
X-Mailer: b4 0.16.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When running binman for code coverage tests and invoked by 'make tcheck'
some tests can fail if they use system installed versions of tools
instead of ones built from the tree under test. Use the toolpath option to
point at the locally built tools so that these built versions are chosen
before system ones and to match the prior invocation of binman. Drop the
change to PATH which did not work as it put the TOOLS_DIR at the end not
the start.

Acked-by: Quentin Schulz <quentin.schulz@cherry.de>
Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
---
 test/run | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/test/run b/test/run
index be8a7f4327b..0399bfb7073 100755
--- a/test/run
+++ b/test/run
@@ -93,8 +93,8 @@ run_test "dtoc" ./tools/dtoc/dtoc -t
 
 # Code-coverage tests cannot run in parallel, so skip them in that case
 if [ -z "${para}" ]; then
-	export PATH=$PATH:${TOOLS_DIR}
-	run_test "binman code coverage" ./tools/binman/binman test -T
+	run_test "binman code coverage" ./tools/binman/binman \
+		--toolpath ${TOOLS_DIR} test -T
 	run_test "dtoc code coverage" ./tools/dtoc/dtoc -T
 	run_test "fdt code coverage" ./tools/dtoc/test_fdt -T
 fi

-- 
2.47.3

