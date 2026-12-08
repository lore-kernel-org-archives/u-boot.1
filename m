Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A57606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 21:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=REVtXpNU;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hWLRaAMw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B9005404FF;
	Tue,  8 Dec 2026 21:20:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TicrlfBwU8Bd; Tue,  8 Dec 2026 21:20:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D119840448
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796764806;
	b=HCttHX58d8vuDXqXsTDQ4dxTdHp9g5eDgXxKTaluDtngH+OqafGgfj/vk69Y94z9yKU/
	 gKNzEcz1+9s5lr4LCzX5s4eQJf5O5ab/nVrn/L5W05dRKBOKMbdU7fgDh3Ug4iD1+jBXj
	 X3NZd5ohmujySmOH1SQ4Jw7hKV3SKZTsZXU9/8N83vDrQNdkgUBClvX2/F334SufRgbYU
	 ZNU9ZIwaCzRBC6Ugk9E22MeT7Tg+I+a7W5zi6+KG8BgBGaBUhFy+gtYpIDVd7LXGuMYf9
	 r7eJyRgquOEyAW7azVMGvTBhEG3UhamPDCjryOEzJnf1HDlhn8g7j13Uq4ejdYhYsHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796764806;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2FKVMX1hcSZXPhs09dpuWcFQgC9FE3vw3oZbslgoJL8=;
	b=LRFB5/maNprbnPWcKUoP52HvsARrC0y0DpD52jZYJe9wbd8iZ3qvvWTt/+9Hh6CkcskN
	 ynM5ce0Hscivubfa4nc5zQiN+mEJxuXNg9loXK9voygMr5WvGrWJok9WpsjcfWxaUGQxT
	 A20CxXpaM6C4ZJsf6oGhEqtKjXQtUzlZq6To+EsJSUQindPHwVWWb/s+wCh4sif2QT7Hm
	 b68Oww3G9FL+Spc9N2b1hhmyvgIJbQ1mO2QF1VLUzQquDCWzyVyXa5zgjMnxtWU6Ne1aS
	 oYOAcOzqaoyKbUr4Q8LsAKMerM14i0ew501F8r2GBsTIvACs4N7vpw2uqqLTcrODeJg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hWLRaAMw;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796764806;
	bh=2FKVMX1hcSZXPhs09dpuWcFQgC9FE3vw3oZbslgoJL8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=REVtXpNUM2GtjMdVZ3l23UI1oy3+9M4YiMo/7FcMF/Xmg0InpCF3DUN0HLRiivLrM
	 2sOjokFBRsW9wuoVHW/dT51eIXveZYKiOwu1xIGer1aIG08Xn807sbQSQ5/c1U6oyJ
	 TM3bcqnkLRZKs4UVZKGT9Uz7MLI/QlaKPVLyVUThuWrr1YLRObMhgh6o6bNTquCoad
	 r69snGQ8JqPBYSsCbgML3v00RPkJ9nnjc5SD3XZxvQaH2wOMmlvSOSGdNxtiQnkgIz
	 SoL+PC6zkWjiAQKlk2XGBeM2oKHr63JJkInmd9iBYmhJ20vNKm6MsPziktRX+lReIV
	 tqQO5qRqKAJIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D119840448;
	Tue,  8 Dec 2026 21:20:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 89D02317
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:20:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6FDA640448
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:20:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mQTGaepS4GEY for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 21:20:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 74E8A4043A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2e; helo=mail-oa1-x2e.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=hWLRaAMw
Received: from mail-oa1-x2e.google.com (mail-oa1-x2e.google.com
 [IPv6:2001:4860:4864:20::2e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 74E8A4043A
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:20:03 +0000 (UTC)
Received: by mail-oa1-x2e.google.com with SMTP id
 586e51a60fabf-43bf9548df4so282910fac.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 13:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796764802; x=1797369602;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2FKVMX1hcSZXPhs09dpuWcFQgC9FE3vw3oZbslgoJL8=;
 b=hWLRaAMw55uZ3H/iHjwxVk/Qam1D9gqj0FCiFHH7WHSLU14rttmzTMB0Z+X5IXPA4v
 8mWXc4bH5yxplHifPEQUlbgOGGtHgiARAdYCJLP+vP8DtaU8xBWFl2B0cgYbHoMyHXoe
 TaizSsmNaEncre3GxGs2gx2gTPdZVIooEKOxUCKTRQIK+0gpsIx5hDBTjkT2aLRWqMva
 a5DsMO9rUv7Azt6TOCVV4QsmaQjdHPFrW11TgVgT3aAn9GznGtM76nMTEotyyMMF5gJk
 tUj4Au6mUiY/3QWanq8e2LQ2QmYwNus9RiXIoPTmyNnt7SYlwLzeA5GF0eswhr9d6Ki/
 OQRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796764802; x=1797369602;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2FKVMX1hcSZXPhs09dpuWcFQgC9FE3vw3oZbslgoJL8=;
 b=KSKoXmNOITtD/DPPRIpi+ICACYS9RTytTiztRpoaObvu0DeTiPM8WyUS2K8sE0Slj+
 kIvxB03hMfcjRuku+T2exGTbrL+fLaMCelrfGGuPqb5gyr8UZhu1jtA/sGWjFVCw22WG
 Bi2dLsSQUnOXItH3jzTEGkR9iMjBppo6yxu1kIjh4klPj0ScD9/xglUI7YoacAhzoA6k
 0iiM/HHw22nPYV3h4Qvzfvux7Xt0DVX997LrrA7GzY4NAKgDreTlM7LQtQ8PfWKchDSZ
 0AJUUPfpGpxAfYO0T6n0oOHy71cLSp71jEVNTL7EOI3+6tetymYzOLPVMUDATCzSjJCM
 QFFw==
X-Forwarded-Encrypted: i=1;
 AL+hErGHFQnplEV2brq+N5fB5PgiceAR0+to5jxi2pu9NmZV7QuY35PsbCuzvl6gO1KXv+aB6RCpYvI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uG50qXgraReL9XYXk46fWIfnxV8n2TlZBWrpFMhG1Xh6qkIcLm/
 IfCJKpHPb3vNnNlefEYeleXz5lZGAn21qaqCrVGiB6TKSUe+PyKvQvFYJGUuD1gFV2E=
X-Gm-Gg: AZFdTZftjEPTrSQjjYyoBMqpyHHASVKQ2QT1sCdy9U5tJcqYstF4cVGK37f7ZHITZiz
 wTGLouyq3cmhgvdP6E06GtsdfQ7oDk/r19lUAlOnAq8FTljTmIN6UTM5LKfD/fLkqozOYGv6bXH
 ISSadhXiRiGgluHFDJVYbrqgvF19qJfBDCH0IRrcyNNu95IXnNG8GbK8aYvNn+9Sdh1h25277EH
 Q07Q49gZcdJcB8qOyGdWFGeAL3TkxMgL/BvNgHXYZheUGlDAfvkvwxD1gft53rVN9S4lZqHICGh
 Qp/KQwL6diXIl8kJCTG1yPCMqKkSs0uTWGsMY0PQsw+7VKt9SBtGElvBgn1NEQU3l26Mu1+vTxW
 dIcUAfgRseu/lYZvNUaioKfpqa0XrwW9TDcbuxwoHHWODFpyIvnSCtclzLeeJKjfEDRq6lUHHlv
 5IZY1ShYTqQ8Y/+4wZtJIsU72YaUt1IQGJ3cS0dAV7/RtsZGXYDnILyl1sNpbCYNdo+FL3W0m9a
 v+yysIN50mWHuMeKSHzWjbL+evUpCFEGvmWofxwz38kIQgvWefyCHXb3NwiKAp2jzSBuWheq5vS
 NWHCWhLqrKtIpg2ujhbIOHwf/MiWUM/UPS7beS1Bhbb0s/+u1fLNr05ccLylrXVXMj7uvfYFFOC
 Om24A+GLo7k7ktmuHGiqaLTY=
X-Received: by 2002:a05:6870:31b6:b0:465:317d:1c51 with SMTP id
 586e51a60fabf-4f510c6ce2bmr266057fac.14.1796764802227; 
 Tue, 08 Dec 2026 13:20:02 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a?
 ([2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4f4c1e1214esm550957fac.15.2026.12.08.13.19.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 13:20:00 -0800 (PST)
Message-ID: <bcc728fe-47e3-4d59-955f-61c35a00c268@baylibre.com>
Date: Tue, 8 Dec 2026 15:19:58 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 05/10] binman: test: fix _CheckSign passing with control
 DTB without signature node
To: Quentin Schulz <foss+uboot@0leil.net>, u-boot@lists.u-boot-project.org,
 Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>
Cc: Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>,
 =?UTF-8?Q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, =?UTF-8?Q?Konrad_Vit=C3=A9?=
 <konrad.vite@cherry.de>, Aristo Chen <aristo.chen@canonical.com>,
 Quentin Schulz <quentin.schulz@cherry.de>
References: <20261203-binman-test-misc-v1-0-eb7dcb980c12@cherry.de>
 <20261203-binman-test-misc-v1-5-eb7dcb980c12@cherry.de>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261203-binman-test-misc-v1-5-eb7dcb980c12@cherry.de>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 8:03 AM, Quentin Schulz wrote:
> From: Quentin Schulz <quentin.schulz@cherry.de>
> 
> fit_check_sign happily succeeds if it is provided a control DTB without
> any signature node. This is obviously not what we want to do when
> checking whether a fit FIT is properly signed in our unit tests,
> therefore let's add safeguards such that no control DTB without a
> signature node can pass _CheckSign.
> 
> Note that no existing tests checking FIT signature is impacted by the
> issue, I only hit this while making a mistake when developing new tests.
> 
> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
> ---
>  tools/binman/ftest.py | 41 +++++++++++++++++++++++++++++++++++++----
>  1 file changed, 37 insertions(+), 4 deletions(-)
> 
> diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
> index d23b186aa84d..8c6c190a22e1 100644
> --- a/tools/binman/ftest.py
> +++ b/tools/binman/ftest.py
> @@ -767,9 +767,42 @@ class TestFunctional(unittest.TestCase):
>          AddNode(dtb.GetRoot(), '')
>          return tree
>  
> -    def _CheckSign(self, fit, key):
> +    def _CheckSign(self, fit, dtb, key, required):
> +        """Verify signature of fit FIT with control DTB dtb.
> +
> +        Args:
> +            fit: filepath of the FIT image to verify
> +            dtb: filepath of the control DTB used to verify fit FIT
> +            key: suffix of the key- signature node in dtb
> +            required: conf or image, value of required property in dtb signature
> +                      node
> +
> +        Returns:
> +            - True if fit_check_sign verifies fit with dtb and dtb contains a
> +              signature node named after key with the appropriate required
> +              property,
> +            - False otherwise,
> +        """
> +        # fit_check_sign happily succeeds if the control DTB doesn't have a
> +        # signature node, so let's make sure there's one and it contains what
> +        # we're expecting.
> +        dtb_data = fdt.Fdt(dtb)
> +        dtb_data.Scan()
> +        signature_node = dtb_data.GetNode('/signature')
> +        if signature_node is None:
> +            self.fail('Expected signature node')
> +            return False

This is dead code. self.fail() raises an exception, so `return False` is
unreachable.

> +
> +        key_node = signature_node.FindNode(f"key-{key}")
> +        if key_node is None:
> +            self.fail(f'Expected key-{key} node')
> +            return False
> +        if fdt_util.GetString(key_node, "required") != required:
> +            self.fail(f'Expected required = "{required}" in key-{key} node')
> +            return False

... and 2 more times here.

I would just drop the return statements and state in the doc comment that it
raises on failure instead.

> +
>          try:
> -            tools.run('fit_check_sign', '-k', key, '-f', fit)
> +            tools.run('fit_check_sign', '-k', dtb, '-f', fit)
>          except:
>              self.fail('Expected signed FIT container')
>              return False

And an existing case of the same.

> @@ -7035,7 +7068,7 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>          # do sign with private key
>          control.SignEntries(fname, None, private_key, 'sha256,rsa4096',
>                              ['fit'])
> -        is_signed = self._CheckSign(fit, dtb)
> +        is_signed = self._CheckSign(fit, dtb, 'test_key', 'conf')
>  
>          self.assertEqual(is_signed, True)
>  
> @@ -7053,7 +7086,7 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>          # do sign with private key
>          self._DoBinman(*args, 'sign', '-i', fname, '-k', private_key, '-a',
>                         'sha256,rsa4096', '-f', fit, 'fit')
> -        is_signed = self._CheckSign(fit, dtb)
> +        is_signed = self._CheckSign(fit, dtb, 'test_key', 'conf')
>  
>          self.assertEqual(is_signed, True)
>  
> 

Then where it is called like this, we can drop the is_signed local variable
and the assertEqual().



