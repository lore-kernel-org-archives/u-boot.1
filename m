Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FD4606A32D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 23:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=i23shA4D;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=liPKRqQO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DA83360B08;
	Tue,  8 Dec 2026 23:13:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K0sr161I5VHu; Tue,  8 Dec 2026 23:13:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A145360B0D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796771592;
	b=sICZmrjnbur/OuxrlXQaCrUrKy+1X4hv3d8pPx40apXrx5sXW5CVGEmRVbal4Uwfe4wW
	 AB8wYJHGt2nPL0dCTCvbj8fxK39g/w3Q0qRN45ARQk66Otnq/6NSoXQr7anWtGC0DhCos
	 E7OIu5vXlfPZylwYpHyVTg8uQVgkTx6XEMQ/aR1VBxNtFwE9FPfZgJYVKRWoVuanX2Dhk
	 pDOU1/piLaRaG+RZEi+XkiI+PTw8O45fDqOKPQnpjPbeHQz1PvlKvbFSKksw2+szKC5k7
	 8PgDKUiLpjnvqwhz3pNPHz1toHnOJVw2R7FSp0hHaLhmEhYEw307CZKYRE7N+HyY/5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796771592;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=UMahn9UwSKRtFVazHZWiLf38CGW4KGVMvUpeSFdZTC0=;
	b=p7/N7zD++6huMShuftm0pim5Q8w6mEKafZb3m6GEGGzzJ1VdxWlIqxdMAt6X1XEw2Pav
	 ZCiabnQ2g7cPPLU7ldM2BC6ltlqWoYKbXTRawm/L+PJmrBaxlgn+6scN0amkpq4Addjh0
	 R5ItXbU0W2xuNbFjo2j717cAPgASZ/2CaWcCT26k4R/yc8b+9lb9fA29Bsv2p8TqInPBQ
	 NOBpE37k/Ho32BKTcrhC+3PkH/sk/Ikv90sZzNq/sDDGjC4nxcmUuRtm+JYNlwuCIjJBG
	 8iYiyudA8zXLN4OCGk1+WeOpjXwFtYpLjyVyFgi/fIBT5F4dCxgmkBz98UnHahAnmRQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=liPKRqQO;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796771592;
	bh=UMahn9UwSKRtFVazHZWiLf38CGW4KGVMvUpeSFdZTC0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=i23shA4D3PvfwVDxu3Do0q4bufSvA55LpWc7+umF7VmcKUGrzJU1W/7n6A+qpjcIG
	 uyXPe/s50u2KJRgFHUGjBVHSBYCzYms9ka9ga7mrYQXQQ73oAapXTqqC+jaZHE/w38
	 NdkAEo+/wqbh9qEHGcqdsFGdtD9p1dFx+mzU5aIYeKVvl6UZYU+7N5Dre1YxdCp3Bh
	 qA/vaZQ3Ym9sZtDxDV2T7dKLICV5VYB6BFk0NjbmPkI2TXfvaiysr5M/WvGfS7toA/
	 nZ4PaSPImjGJEa7UkB/LKKkq3rZn9+jMJn6stVxYArJST7ddKM8dTtRYpQTw3VkoCr
	 Brae3mi5pIX7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A145360B0D;
	Tue,  8 Dec 2026 23:13:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 84CEFA14
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6B17260ADE
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GSFEVCPRCQ0h for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 23:13:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 76C1960AFF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2b; helo=mail-oo1-xc2b.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=liPKRqQO
Received: from mail-oo1-xc2b.google.com (mail-oo1-xc2b.google.com
 [IPv6:2607:f8b0:4864:20::c2b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 76C1960AFF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 23:13:07 +0000 (UTC)
Received: by mail-oo1-xc2b.google.com with SMTP id
 006d021491bc7-71c180e6d00so178363eaf.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 15:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796771587; x=1797376387;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UMahn9UwSKRtFVazHZWiLf38CGW4KGVMvUpeSFdZTC0=;
 b=liPKRqQOGMYInbwDNkiUwBBxEI0HEMKwr3xld28SMQrX4se5BQv6k68lcWQjAdZZS+
 bjUuVlsV3JQxO3BP59lUVNGrBpwr3qPXGK/6HkiTAZWeQoYXB+3cjEQa5xHheyfqq2tJ
 P+ZcKvNpILzezJqAfFm2HJgyzRuS0I6hndIEtd47UpvEkhykDqqIbRdoE+WV0rvYag40
 U49i6Sd5cmo+oKi4RzQHCh0ZHHmBR+N2rdRJyo0+LVi/RkhObS8WwkbaYUCo8AHuRQNq
 OQljYfImA83fl6F3X5JHN6+i8DbnIWApOVWKFT4AlwqKep6bcJI15gRJXKrwWC2o8cuh
 HFDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771587; x=1797376387;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UMahn9UwSKRtFVazHZWiLf38CGW4KGVMvUpeSFdZTC0=;
 b=LeH05r4jFJwGtdzRYQV6SHJd+r/ev+7tDVk4L9EBz/4lxEiFYMkE/p4vQqUVW+vXh9
 U1QnicpoXL8XDeezuxzVu3qOsMEDksuDU0231k7XZxVLOtfuZhsgpVRukmW5XQ7GmDXz
 QuDZwx7YDWHOnER+YUqN7KNEez+pPJek6a3iZoQLbx+ueVRdlnvRxsRtOpckdxDCWJ0z
 Nta+crtHswkXlTZ5N1TiURbGyQVzutEbXgdJVcH7xBIe0GdY3ja3Me+DHwkIAIfv1vlt
 KZ4iKTHSat7FfWVE+6Z4wbjdSOivnmERm3k6Ugm9P4iE7VhLWpjZfh52b+QEhuyE99tF
 Al0w==
X-Gm-Message-State: APuU4Z/Bhxpzlyt0w7R1aph1wSObBlHZ7YMmBkx7JJkkkk9TD5lao42g
 Oq+S/TNMXWhlUv0Ott7T/U8ttXumMOGgJpoJ8m4cs2JaUKLhNhJgjLmrLhcCwsvvsF4Qx04nagJ
 Pb08J
X-Gm-Gg: AZFdTZc3P3/sdTgkezDRu4hKeLicMEen+Ixce0nORRbNOUqvEtYQxJrHh7K8MwCntoM
 8Io4Ro85qgEVDmS91HIj6kb2yDZnVPmwxjecCDgHE8mQr14as11LKXkGfdxIrTgj6msMjJIa+88
 53ExdumovmhlBpGcbUdJkN+QN3CWGddJ/h7AOyXRUL6B9wiAGhPfe2e+1GngoHJe8kZ0raAHMh1
 4TmiIAJLnbKCr9CfwTEEZTc7p4L8UYz4+KZaYBFQRMLJtOZ+u/yHrslz9V/4zfzYusAR/2qWn1k
 a2inf46xSCc1vEhpA6onjwnNNiKJ5M9dq+e3UCbSDM8EFbJxbDqrcTAT74qgdDfdFErNKB/Tf+q
 m5VMk4Db5hBsfz0OvSjL1BYAqpNliaBgap92iPZey+kXQSwKv7bJw3Eo6h1TIX4MNmYgx0OtXa0
 7fd34e2wDpdKtfT3NAhmfBjRz96LitFfroTcyBzcJ7L7SDuyOAwZeKXQFD3no1xcLYytsDPD7Z8
 v/48xuAte5sdDHa25D1gbkhc+ZuJoUyiQLMnWUzyDlghBsipmcBYp7wAVKPpOcXXUujs9DqoIQp
 b07TUIsAwXKt23QlUiqQXpxZZeZKCjdNvw==
X-Received: by 2002:a05:6820:a78d:20b0:703:10f3:89e4 with SMTP id
 006d021491bc7-71c29b8b9b1mr655794eaf.42.1796771587092; 
 Tue, 08 Dec 2026 15:13:07 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c2ace1038sm768747eaf.14.2026.12.08.15.13.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:13:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 04/14] buildman: Use mock environment to ignore DTC
 variable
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
In-Reply-To: <20261204-qcheck_fix-v4-4-3cdf2e164297@linaro.org>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
 <20261204-qcheck_fix-v4-4-3cdf2e164297@linaro.org>
Date: Tue, 08 Dec 2026 17:12:04 -0600
Message-Id: <179677152461.2112139.7474784138936082100.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1283; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=rFkj3PiQRrzmIGsXNuqUl71R1tE3MetzpRpkY8DM4fE=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrGI7Wy4HrXiMRqozQ2aXVr6JsxzOMAg23/L68+
 kqM1myHmkKJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxiO1hYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AflAH+wfVtE9CZ1q61Z1ptGsoFrcYlkVOFJWZJNOdrZn
 KxuqaQGDa7sIktTZJu5syBgd6wUzn23aFBq4uU76Tmd6nwnBm1fYk7Ik9houxjuCD29OeGdMmht
 +rRMw5g31cPQgNiMzvPvUNqxCLbfPEURFevbFCEZ/++gIKK5FzlXZYzOkCb43143CyDP3PQiGgL
 CqQSDXUK2sMLJyiybZzDXwqOzBpeeQNA8xI7GjgMHwNzkqHSSmcvsFlGNjKapcaJfU2AJBy+q88
 JqygGb3S+CCozq57ymJ7bRzEtSGSujrrwp0Szw2eN1tYJ2LeDAUhM0JYWC+Osg9gHVdS4uy/0+R
 PacY=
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> When testing the toolchain setting of DTC in buildman, use a mock
> environment to avoid making changes to the environment and give the test
> more control over the environment in use. This avoids test failures due
> to being passed an unexpected value for DTC.
> 
> Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
> Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
> ---
>  tools/buildman/test.py | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/tools/buildman/test.py b/tools/buildman/test.py
> index 7ee9496ffb3..a5566a9ab89 100644
> --- a/tools/buildman/test.py
> +++ b/tools/buildman/test.py
> @@ -1012,8 +1012,10 @@ class TestBuild(unittest.TestCase):
>  
>      def test_skip_dtc(self):
>          """Test skipping building the dtc tool"""
> -        old_path = os.getenv('PATH')
> -        try:
> +        local_env = os.environ.copy()
> +        if 'DTC' in local_env:
> +            del local_env['DTC']
> +        with unittest.mock.patch.dict('os.environ', local_env, clear=True):

This is more complex that the old code! We can simplify it though:

        with unittest.mock.patch.dict('os.environ'):
            os.environ.pop('DTC', None)

-- 
David Lechner <dlechner@baylibre.com>
