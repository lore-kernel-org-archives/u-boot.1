Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57CCA606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 21:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hmYw+p1P;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FyqKfYP7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AD9DE60AB2;
	Tue,  8 Dec 2026 21:34:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8-9lukUdCbFb; Tue,  8 Dec 2026 21:34:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9D432605E7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796765683;
	b=drcc74LmaGwkzb7HKaiBttyrzcjqMoGY6UnR/waowawqyHNN/id0/d7++atRle/cSVLs
	 Xs0WuRMwP5qKCBfmtkKeRHKrXkA8mA9FmG62/eOLSQE9HZ9r0SVsXD6aZhqa8lDWiQLUx
	 /l56bC3y7uEzF6W+8HmXAWMle1qSm50I1GydfuB22xmOHAINw6/mdnfDvL+mo2m/6UctE
	 tXJlbD0exo1HjR4QoRtoKYKBt+UIhPI6THBsZ3dubI84WafsdzvCVjD0iT5Y/iq62Na52
	 O9M17or48cOHOnWnrkOIzcQgdk3/qJWyeyQv8WvvnwkciGYB/fHAifJMeesD3sHwRfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796765683;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=n5KF8ANEcjVE5UfKB5eyM5eKvuxO8Q4fOCWZtDlHj/A=;
	b=mX3Feq5bAmEtrFNcTF0Ng14yPMKiPGFcM2z+/rsUQmlTbNmZ6nY3l9PHq7CGC82DYQa/
	 p3xpDpbFUmfd7X4rtWxU6TQfTEA06JYhR5YEosD0mlht9Cf+kv+3iSUeDRjkA9VBzFDD1
	 h0qnwz1yZ2/NfLJyQRT0MxoStK8zRXal3xyNYGZrcc+cWa7g6XCzI/p+apHkXVHSYBh6Q
	 ohG6nm4xfe4HHtvDpnIz7RCBo+U1nM22DTRrsTNCGKfQsCxElsxy2uRDIkMM8xsoexTao
	 OTJ8K/uX4fjwLH5UNyE/kdXKJQIQV0StrMj21M62vr5i21wNAUe2drZcJp5UJe3ARJA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FyqKfYP7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796765683;
	bh=n5KF8ANEcjVE5UfKB5eyM5eKvuxO8Q4fOCWZtDlHj/A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hmYw+p1PLHxBAKXzSfX62Mkz43ZWieoLOZl832gmg+EieYojOnTwHowevZxIX7oJ5
	 CJ/hvA/YkRVe7W6UBSVTkVcL1dDz78m7jaeXZz4R+nZKvPDvFBzzZEBjStYsHbOgx+
	 +f1UHo4QLCkC4mrxILnGKnAPak0MH5NFPigjoW491ZY/PbGuriTl3mPq1MHGMlotKA
	 Ss8IurGb+e/nIkQxWu1/iiJCJL1zDUDPTQoVFKeVTll3xFJiYLZJx+PIzOQsJq0UCf
	 hiuClEUs58oKvy1t+viog54bfvbjAJu4GH2iGqmyQ/sGjggDDbPz7LZ1T/HZPTsa3j
	 R1U9zahTHGEBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9D432605E7;
	Tue,  8 Dec 2026 21:34:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D5A12FF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:34:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F2F7A605E7
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:34:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IcI5HUxhr_LC for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 21:34:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 02EAA605D7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::229"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::229; helo=mail-oi1-x229.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=FyqKfYP7
Received: from mail-oi1-x229.google.com (mail-oi1-x229.google.com
 [IPv6:2607:f8b0:4864:20::229])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 02EAA605D7
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:34:40 +0000 (UTC)
Received: by mail-oi1-x229.google.com with SMTP id
 5614622812f47-57ed36fe509so97555b6e.3
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 13:34:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796765679; x=1797370479;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=n5KF8ANEcjVE5UfKB5eyM5eKvuxO8Q4fOCWZtDlHj/A=;
 b=FyqKfYP7U3mX7f3uP1I+jitgQpJEdMoVPE4pTYvQv464Cvq+HHBtn/LjnaDnFDQ9gl
 gKzCau18UJG63V9t8lNEmFIEh1TJPK8iaVWvkWZcypqnp7EcwXyaxGLCJoTlXLTuNAyz
 K6hVODw0FFyjwu+Y9/4r+wkr8Vfj9js09cJujIAQqTMFXHNGzFpavez0kolngF9T4l9F
 vYWtfgcojXrSf+vtYmJCC65zWyO2YUsCyqiirkq7g36mMcDkbeFDX3tss/OsTM0W7VLu
 leuPZ0SFZZyl9i6x5VM93R06qQ2aHJ2f5FGKlq+rM4VtPjFqAxhOpK0CTV+b3V9w1n0t
 ucZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796765679; x=1797370479;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n5KF8ANEcjVE5UfKB5eyM5eKvuxO8Q4fOCWZtDlHj/A=;
 b=v9G+q9FwbzYjUGqarmmezYSyqPAi/SO2aFO2qgHQMDXxtVZ5hNWss3YF0fXMaQKEkX
 9oPr3PBf2zWCo+dMeTT4Lp0cMj5kKGfyUDc08AycFr8+tKH2cze/5/7jiYN2U/dHPuyg
 WlGHC6ogASU9DQKzpi7fI1Gl+/Nr+gfH7tm2wulaCNqDOEbvWkd2Il4ilbebtht6nkBK
 BEHk1oQn6yWUCRP4YuVIeH6tgnuKDu5Cq07ky29lN+SW6p0I7DhJ1fPGih9EbFTeiiGH
 l1mHHJEfPNHxFqyM3QyOJf6nzetw6dH0dE2e2wa9VoaVI7XN4UpQ7azIatH93wtl5uhA
 mNWA==
X-Forwarded-Encrypted: i=1;
 AL+hErEBsBXRGAJObvOO83/oP5AytPFDVaIPwnd9CcZnNiEzFMntv9PXwzXerBRzb2bqQqaza1Kf4SQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/zEnCCuWsXWdWFQEnpzcgcsXhfC6WMrCnX7PW9SS3wCNledwWM
 XnGc/67kYJB6s5WbhRkLGdWkCQNQjCAl18L2F5CA4HCU8YTdZfCIyTS5X60rgT8B2bg=
X-Gm-Gg: AZFdTZf87r9/UmnpC92N7QSvsf0rQC+iojRXJAVlp4NGTTRjbUkSvBWOcSEMK4crA9U
 0acZTaWzbvHAWfEjXoNGw5tVbINx4CdHY8pTr/JRK5SwSCB2GfHNhUUDH9eL6/RIAGbCfUkgaHt
 Cm8/j6shMSOuPik3nlCT/dY0j0gZ4O5z+knYZUXpP1bXV46FadTZrtrOwEKyDQxBYEaIgaWi593
 +BH/Q6skNmuNQykKlVmARYqbNE/RB7KyyyncpVj9kbk7yDzmaQ60J+v7VC2Q1J7Fk7O/4N80cEB
 nei3dqZMXZ+9fQKyVFaLBm2/BA8Xygj+s+btmTn7Ed9yWzIrsQx+97wPmaD5eeAdnOzvf7vnSgy
 E4fTfVLwFYF/Wj1SeUeb2di8l2AAlfL/9DitfMT9yEpl6GFiyav6e1rt2O1QIHp20PyxU6rmhLE
 r/D6JWIZnhB4r2Gqc70j8SOP6B6BgfFjZSfy15SHs1n4ytYxqpOqSD4DoLUpGqhsKp6BQGWftQr
 kNzHe0Jfd8+4wkY+nbm/p9yqqx30YHJm75P5NQOHtOSyAwiKNnSVv74VGJzMp5tRRhSKyABIPXi
 kl8IGmYpINHTA1IpZnCt9aSsRSq7B8VKtgebf8EFjR2JVtVNB9BVz4dwBUeWiGqylNZ4nJT8mXo
 R6ilzRfJYzyQG4FmIKheXE0M=
X-Received: by 2002:a05:6808:bd4:b0:574:c5e0:3d27 with SMTP id
 5614622812f47-57f93eb7f3cmr534435b6e.44.1796765678965; 
 Tue, 08 Dec 2026 13:34:38 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a?
 ([2600:8803:e7e4:500:448d:a5cf:1d6f:6e8a])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4f4c1030fedsm592190fac.11.2026.12.08.13.34.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 13:34:37 -0800 (PST)
Message-ID: <49c8d47a-244e-4f8c-a85f-7457b6567dec@baylibre.com>
Date: Tue, 8 Dec 2026 15:34:35 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 08/10] binman: test: check image signatures for signed FIT
 images
To: Quentin Schulz <foss+uboot@0leil.net>, u-boot@lists.u-boot-project.org,
 Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>
Cc: Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>,
 =?UTF-8?Q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, =?UTF-8?Q?Konrad_Vit=C3=A9?=
 <konrad.vite@cherry.de>, Aristo Chen <aristo.chen@canonical.com>,
 Quentin Schulz <quentin.schulz@cherry.de>
References: <20261203-binman-test-misc-v1-0-eb7dcb980c12@cherry.de>
 <20261203-binman-test-misc-v1-8-eb7dcb980c12@cherry.de>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261203-binman-test-misc-v1-8-eb7dcb980c12@cherry.de>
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
> The FIT images generated in these tests actually have both
> per-configuration-node and per-image-node signatures, so we can test all
> are properly signed in the same test by simply adding an additional
> check with only the "required" property of the control DTB changed to
> "image" and run self._CheckSign again with the new control DTB.
> 
> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
> ---
>  tools/binman/ftest.py | 73 ++++++++++++++++++++++++++++++++++++++++++++-------
>  1 file changed, 64 insertions(+), 9 deletions(-)
> 
> diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
> index 985059eaad13..194665090d6d 100644
> --- a/tools/binman/ftest.py
> +++ b/tools/binman/ftest.py
> @@ -8491,15 +8491,20 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>              self.assertIsNotNone(signature.props.get('value'))
>  
>          fit = tools.get_output_filename('fit.fit')
> -        some_dtb = tools.get_output_filename('source.dtb')
> -        dtb_data = fdt.Fdt(some_dtb)
> +        orig_dtb = tools.get_output_filename('source.dtb')
> +        dtb_data = fdt.Fdt(orig_dtb)
>          dtb_data.Scan()
>          signature_node = dtb_data.GetNode('/signature')
>          self.assertIsNone(signature_node,
>                            "source.dtb mustn't already have a signature node")
> -        tools.run('fdt_add_pubkey', '-a', 'sha256,rsa2048', '-k', self._indir,
> -                  '-n', 'rsa2048', '-r', 'conf', some_dtb)
> -        self._CheckSign(fit, some_dtb, 'rsa2048', 'conf')
> +        for required in ('conf', 'image'):
> +            # Copy a DTB without a signature node to make sure we aren't
> +            # relying on leftovers.
> +            some_dtb = tools.get_output_filename(f'source-{required}.dtb')
> +            shutil.copy(orig_dtb, some_dtb)
> +            tools.run('fdt_add_pubkey', '-a', 'sha256,rsa2048', '-k',
> +                      self._indir, '-n', 'rsa2048', '-r', required, some_dtb)
> +            self._CheckSign(fit, some_dtb, 'rsa2048', required)
>  
>      def testFitSignKeydir(self):
>          """Test that the keydir EntryArg is passed to mkimage"""
> @@ -8590,10 +8595,20 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>              self.assertIsNotNone(signature.props.get('value'))
>  
>          fit = tools.get_output_filename('fit.fit')
> -        some_dtb = tools.get_output_filename('source.dtb')
> -        tools.run('fdt_add_pubkey', '-a', 'sha256,rsa4096', '-k', self._indir,
> -                  '-n', 'dev', '-r', 'conf', some_dtb)
> -        self._CheckSign(fit, some_dtb, 'dev', 'conf')
> +        orig_dtb = tools.get_output_filename('source.dtb')
> +        dtb_data = fdt.Fdt(orig_dtb)
> +        dtb_data.Scan()
> +        signature_node = dtb_data.GetNode('/signature')
> +        self.assertIsNone(signature_node,
> +                          "source.dtb mustn't already have a signature node")
> +        for required in ('conf', 'image'):
> +            # Copy a DTB without a signature node to make sure we aren't
> +            # relying on leftovers.
> +            some_dtb = tools.get_output_filename(f'source-{required}.dtb')
> +            shutil.copy(orig_dtb, some_dtb)
> +            tools.run('fdt_add_pubkey', '-a', 'sha256,rsa4096', '-k',
> +                      self._indir, '-n', 'dev', '-r', required, some_dtb)
> +            self._CheckSign(fit, some_dtb, 'dev', required)
>  
>      def testFitSignEngineNotSupp(self):
>          """Test that attempting to sign an image with FIT with an OpenSSL Engine
> @@ -8748,6 +8763,26 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>          fit = tools.get_output_filename('fit.fit')
>          self._CheckSign(fit, pubkey_dtb, 'test_key', 'conf')
>  
> +        # While it's the same basename as pubkey_dtb, this one points to
> +        # source.dtb file generated by self._DoReadFileDtb() from this function
> +        # and not from self._PrepareSignEnv(). This one doesn't have (yet) a
> +        # signature node.
> +        orig_dtb = tools.get_output_filename('source.dtb')
> +        dtb_data = fdt.Fdt(orig_dtb)
> +        dtb_data.Scan()
> +        signature_node = dtb_data.GetNode('/signature')
> +        self.assertIsNone(signature_node,
> +                          "source.dtb mustn't already have a signature node")
> +        # Copy a DTB without a signature node to make sure we aren't
> +        # relying on leftovers.
> +        some_dtb = tools.get_output_filename('source-image.dtb')
> +        shutil.copy(orig_dtb, some_dtb)
> +        # The generated key is stored next to pubkey_dtb
> +        keydir = os.path.dirname(pubkey_dtb)
> +        tools.run('fdt_add_pubkey', '-a', 'sha256,rsa4096', '-k', keydir,
> +                  '-n', 'test_key', '-r', 'image', some_dtb)
> +        self._CheckSign(fit, some_dtb, 'test_key', 'image')
> +
>      def testFitSignPKCS11Object(self):
>          """Test that image with FIT and signature nodes can be signed with a
>             PKCS11 OpenSSL Engine with a specified object="""
> @@ -8837,6 +8872,26 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>          fit = tools.get_output_filename('fit.fit')
>          self._CheckSign(fit, pubkey_dtb, 'test_key', 'conf')
>  
> +        # While it's the same basename as pubkey_dtb, this one points to
> +        # source.dtb file generated by self._DoReadFileDtb() from this function
> +        # and not from self._PrepareSignEnv(). This one doesn't have (yet) a
> +        # signature node.
> +        orig_dtb = tools.get_output_filename('source.dtb')
> +        dtb_data = fdt.Fdt(orig_dtb)
> +        dtb_data.Scan()
> +        signature_node = dtb_data.GetNode('/signature')
> +        self.assertIsNone(signature_node,
> +                          "source.dtb mustn't already have a signature node")
> +        # Copy a DTB without a signature node to make sure we aren't
> +        # relying on leftovers.
> +        some_dtb = tools.get_output_filename('source-image.dtb')
> +        shutil.copy(orig_dtb, some_dtb)
> +        # The generated key is stored next to pubkey_dtb
> +        keydir = os.path.dirname(pubkey_dtb)
> +        tools.run('fdt_add_pubkey', '-a', 'sha256,rsa4096', '-k', keydir,
> +                  '-n', 'test_key', '-r', 'image', some_dtb)
> +        self._CheckSign(fit, some_dtb, 'test_key', 'image')
> +
>      def testFitSignKeyNotFound(self):
>          """Test that missing keys raise an error"""
>          if not elf.ELF_TOOLS:
> 

Looks like a decent size of code repeated in each test. Should we make a
helper function?


