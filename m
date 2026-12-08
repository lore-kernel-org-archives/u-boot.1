Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72949606A339
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 21:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xcXluBEY;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UZ4AMzie
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4A22E80D10;
	Tue,  8 Dec 2026 21:22:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jq1GdXLrdP7m; Tue,  8 Dec 2026 21:22:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 85B288086E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796764947;
	b=Ny2rB7/5kTnpTyXuHg1/rn1qm8SZjvzsCnrIbdtK/wfIR8ElXjOOqc0kNdUSFVuCRZBj
	 MKW535JFJZcgDnudSRZJ/+UNYxORZP+7WMgBGM9YVZHVFnI9eaHdeJfFaoZCw04S/ZI6a
	 1U70c4/kuLIQp8ycoi1Mnjy4bjS36jsMfZ2pA54IRCxu1JfAQiNVztWAmEFx//sr6BQmv
	 V/b4CNXYGF7rtB7BNWf12d/QqJAzzMLnlxYR9zjCi9fBU6agu0iV6hpLUAWcRmuhRJZ2S
	 twDeuO0ByRL38Q6SWypM64INmh8CnEt7zvhVmLJbXQ3dIO3B1qVqdlULbBdp+a9p5lA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796764947;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=E3541LRdHE0vyXFatGQTKxnfNgrxdiVkSrYO5czsx6E=;
	b=rG6Yx4iZsbmuYrJCs+qX6vTEbyVVxredSELDDlGu2NiFk02v2IKBpdr4zfWU76Qg8PAt
	 eHlXLHGtyW3/oMTEt5WjdV7nf1mWJgK02a3oApKZV1lw7F1oMso3Pw1i2f5zbWiOwQxgQ
	 mw9FeJK2cxpsm67queZQ2ujbuj5dNvBUf3uTfF7uP6OSrICLP6pDUkmAjBhDB0/oNjXIL
	 fjHTuFsYIh7TsWSsgh1T2Vz5GVFYMrYoCmkbqXIRA6eji5PcIZ9tYe3+1dIrZ5bOdoHTX
	 /k6WWfIANTveDt6RR3tZyW5BQViUj5WS/y4J5/MbaybXTUK1DrOS+noJkTjx1KCVZ/w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796764947;
	bh=E3541LRdHE0vyXFatGQTKxnfNgrxdiVkSrYO5czsx6E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xcXluBEY3y4JGfc4wa5uU8N+4CLrwFLVG2tD0diDFF/tLrVtlf1AVEzxbUmTMgM+s
	 YPSHJO5EabV1Py6M9g1TvDnv9Ludn8i9GbhChnnM14Vdy7C3+SlQxnLVtbTnPU9OdP
	 cubnCRNHdmummKqlo2q4QMGisODTMINU1XAww785n2Jv+aNuIciHi+rmYOv/H/8VlW
	 u3ERl7jSLIMBZ7pQl9abY5KpUx4+QNlO0SfXoKDPXX9KYSmqPOPy82fZEWul7+q01i
	 3p+H/+5mrfOZbp+OPcV/BmfXgJlG3XSD9cPi6YlNx/+kWIB9sQufmsOTLvAxVGxXSY
	 CxHeVLvuPjvGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 85B288086E;
	Tue,  8 Dec 2026 21:22:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 33D5A317
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:22:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2592B60A8D
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:22:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id veRxlbgOH7p2 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 21:22:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4323B606C9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2e; helo=mail-oa1-x2e.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=UZ4AMzie
Received: from mail-oa1-x2e.google.com (mail-oa1-x2e.google.com
 [IPv6:2001:4860:4864:20::2e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4323B606C9
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:22:24 +0000 (UTC)
Received: by mail-oa1-x2e.google.com with SMTP id
 586e51a60fabf-4a85c656c58so154287fac.3
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 13:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796764944; x=1797369744;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=E3541LRdHE0vyXFatGQTKxnfNgrxdiVkSrYO5czsx6E=;
 b=UZ4AMzieFXhhWUPoiTJ17IKFO5txFQObIVjqok5j9WY3RfVPkmDZ6hSbrV6is4zVBx
 ypZz6Uj+XYwFHLLgZZ0o8mxsdQdNZ8mSnJvUiu5wt8U0LI2x3HurEfLvy4BpEt5PzORv
 4NK8mm1W0+aTCphl2fmGEjy8qdyWf3HyMAbXZe2o/fOJ1+OWgCU+8vlZ7avLgvxBzpV1
 1O+p9WU9BZW/mMjgiP0AkKKsfNxIJJGCd9664fr/wol2226HFm+gNHmTFt2RZY5zSifK
 unGVtIoQedYdsL2y4vED+5y1wWZF6IFtvbzubEuL320jBP9WOGP+qavHrf3gEzU2HZqu
 6RwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796764944; x=1797369744;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E3541LRdHE0vyXFatGQTKxnfNgrxdiVkSrYO5czsx6E=;
 b=jmE0+Y8HXdDpQFENTQGv2vFm6Trw2moDYy8PqGehF0BzrqkkQPhpanG0qfIDljWXcF
 ec0kwESzU3+nNooCYpeN533UXPgYtNJM9GsZjZu0oCj6eiq3/o+joaADD8hFs8SZGxnZ
 6FoWIIyIEcLDLoKI3ySKidID2dCkHExCXcIXGCx1mPUMGyM+pQI6Zixolr83xJEfwGh7
 jB5beIekyy4awW/LABtlZWqiWzdgMoQv0qtxg1Jk4Rrii3+U2TxTG8A+cdyxusN3QB6F
 kCklErvsgVZZ/n2uIFwWt5QXxHFVzmdh2evv5uvCxrEGt1Hu9KihByfVNRJfbdPEJI1/
 dT+g==
X-Forwarded-Encrypted: i=1;
 AL+hErGfiQUzSaqe0HxtQpX/IQGaU0DE6s1w+UNHVoaYnbt/z9u9JRvYmVZ2dXsSWvNrzzP4cG+bzQk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGDXn2bfNSJ5VFSPnVWUrn0mlkQmkDFbW8wxqHSnKw3SEYu3bSK
 QQre327wSkBYhTdCloR41SEr/F2/E1eQ6OLammP8Em3lASKVBZyY9Bu8ChM18x9Yq+o=
X-Gm-Gg: AZFdTZdQ3QETm5nN9Q70Q4p1W+tOjsYv5XibBUaqwtqfOvfbhBqz5qR4tr1MSNbgkJX
 zyUduLR0DUatW8SR0wWbPBBhB8kPO64qYy55bzY7xsXxnm0FrT9kXBG+eKbaQMzXxG011MGpGT6
 rf/FZ4IogsV1eVDZKIyIoHDPJ9xvBsy+FzzxElaAQoEXGRqN6Gu5ilurry/IQzaVQXDB6o2lfEa
 RkLTJ+3W7Pk4PkbmsuqwrZTX6rjYL8B1G+flKQ3IKgHwmG3oHbXMJi0Mq5A1sfiLQXO4qjBSw8+
 OcvuQOoInUkos6ls3to+O06wBv/Klp33xXBJzzXV+LJj2ijJwxtWY3iXcukDVKP3QeJPXtmIjhI
 R9pEAIt4MyP8lokQkm+5h83YQISizbTqupeBqUyuAgLSimpMGJwYs/QOGPhTCT3lHe+VQ6s12IS
 jbjCMEVglR89fekPnQDkzfYGaY1CXweXAwlA7aQWT1JjxEebpZdi7YK2kNfIfQhTaC7vhJdSH88
 VOK6nLWDwcI+P6WJPBvINGAhfP+KY0dwGRtC7ljup8b74lRdpq2U/hmuHMmMzviqG4w0e3nsvKg
 Yrd5GcSEcIbp1uINREQWTjU44aFG5qBPzAFvbesWmmvTem2xiZwt3hlA14Hm4fp/iuSK+SklNK3
 jR78=
X-Received: by 2002:a05:6870:c08e:b0:4a9:5267:fd9f with SMTP id
 586e51a60fabf-4f51504fc3bmr259616fac.15.1796764943717; 
 Tue, 08 Dec 2026 13:22:23 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a?
 ([2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4f4c1e1214esm554913fac.15.2026.12.08.13.22.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 13:22:22 -0800 (PST)
Message-ID: <f69c703d-051d-4869-b196-95be05413df4@baylibre.com>
Date: Tue, 8 Dec 2026 15:22:21 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/10] binman: test: migrate FIT signature check to use
 _CheckSign
To: Quentin Schulz <foss+uboot@0leil.net>, u-boot@lists.u-boot-project.org,
 Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>
Cc: Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>,
 =?UTF-8?Q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, =?UTF-8?Q?Konrad_Vit=C3=A9?=
 <konrad.vite@cherry.de>, Aristo Chen <aristo.chen@canonical.com>,
 Quentin Schulz <quentin.schulz@cherry.de>
References: <20261203-binman-test-misc-v1-0-eb7dcb980c12@cherry.de>
 <20261203-binman-test-misc-v1-6-eb7dcb980c12@cherry.de>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261203-binman-test-misc-v1-6-eb7dcb980c12@cherry.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 8:03 AM, Quentin Schulz wrote:
> From: Quentin Schulz <quentin.schulz@cherry.de>
> 
> Be consistent across FIT signature check tests and reuse the same
> logic to validate the FIT is properly signed by calling self._CheckSign.
> 
> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
> ---
>  tools/binman/ftest.py | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
> index 8c6c190a22e1..db3334de1619 100644
> --- a/tools/binman/ftest.py
> +++ b/tools/binman/ftest.py
> @@ -8558,11 +8558,11 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>              self.assertIsNotNone(signature)
>              self.assertIsNotNone(signature.props.get('value'))
>  
> +        fit = tools.get_output_filename('fit.fit')

nit: why assigning fit far away from where it is used?

>          some_dtb = tools.get_output_filename('source.dtb')
>          tools.run('fdt_add_pubkey', '-a', 'sha256,rsa4096', '-k', self._indir,
>                    '-n', 'dev', '-r', 'conf', some_dtb)
> -        tools.run('fit_check_sign', '-k', some_dtb,
> -                  '-f', tools.get_output_filename('fit.fit'))
> +        self._CheckSign(fit, some_dtb, 'dev', 'conf')
>  
>      def testFitSignEngineNotSupp(self):
>          """Test that attempting to sign an image with FIT with an OpenSSL Engine
> @@ -8714,8 +8714,8 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>              self.assertIsNotNone(signature)
>              self.assertIsNotNone(signature.props.get('value'))
>  
> -        tools.run('fit_check_sign', '-k', pubkey_dtb,
> -                  '-f', tools.get_output_filename('fit.fit'))
> +        fit = tools.get_output_filename('fit.fit')
> +        self._CheckSign(fit, pubkey_dtb, 'test_key', 'conf')
>  
>      def testFitSignPKCS11Object(self):
>          """Test that image with FIT and signature nodes can be signed with a
> @@ -8803,8 +8803,8 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>              self.assertIsNotNone(signature)
>              self.assertIsNotNone(signature.props.get('value'))
>  
> -        tools.run('fit_check_sign', '-k', pubkey_dtb,
> -                  '-f', tools.get_output_filename('fit.fit'))
> +        fit = tools.get_output_filename('fit.fit')
> +        self._CheckSign(fit, pubkey_dtb, 'test_key', 'conf')
>  
>      def testFitSignKeyNotFound(self):
>          """Test that missing keys raise an error"""
> 

