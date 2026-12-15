Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD4A606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 19:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OUjPmXwL;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jGGx5oNs
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 75BF281EF7;
	Tue, 15 Dec 2026 19:47:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R3Ecx2Ga_I3a; Tue, 15 Dec 2026 19:47:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4FCCA81226
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797364078;
	b=rAKsWIDtyJJ/rs97eg8eC30xV/hTuHbognaEs1OJLpbjeeyWsJPlq1dUKzRBWNWcqPnO
	 G0ZdiwAkqOH26SjDq2vcuEBFYQwIv4kqnrKcZvaRpUkSLJTmeTWw7tmBLLxPqo1LIxTXn
	 wi3Ylcu15YPSJ/c1yvqjqjj98j08bAWi+JX40ISlyA1HMcy6kH8+XzOX76wz+fs2Kp3sM
	 NOv2dEGPEGooRaLe1Ed5eov49xe273+2Y6zZqhPIQqNdkvnFfVJqEgTdlMq824HtuZAIb
	 YzvxqtEwp4fBSdVFJEWqkWd1qckDICJrcnmr1bOQW9w/YxH/uOcXwgJOPGtT0QnloCA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797364078;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5YbIlr82uKNnVdKouWQyv+JXvrO/w1B8iD+XURS9BPo=;
	b=A+BCW0HzEQWTZ9BammIsmrBhr0N+hA0qDl5eeN1X5ywLWe7vSnblmiAGLALh2VjrlMAZ
	 pGbSTCXe49Va0duqGFlwUeiETCNFMifhE+N8qqMm0DeVfQuOtY1q4Hi6cxNof0EZkn/uo
	 V4lb/oH0RCsyfLxQsgfBPc9dcEkx5uaeRWM2Nt5FF0+mPfJHSVpwRJlas7W4W3orDd00a
	 aHTvOzesIVwhZxBGGAnBZX/REHjyqtJk2MqwqLO3QeLLRtbUgOLjxKEHhl7xmPpnms+nD
	 8NbeAGMDoQplqJmMw6RJoBNi1VW2tt3FIjN6nfBjWzM+Q1/KrxuxmOKga00WLZhmDiA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797364078;
	bh=5YbIlr82uKNnVdKouWQyv+JXvrO/w1B8iD+XURS9BPo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OUjPmXwLv/1HSsovwrQZe3DQ8DPiXdXb1Wj94/U3ReLL9X/0NP+1h6GuQhTVlbQNp
	 tAOQjUUd6AgmfQGXbZZJbfHoi89nAksCa4oG8hhV3dXXgVUDTyB4wxuFVZnav0ya66
	 6x+o9PT0GZN/YIyF9SHMlsf3/HOOZzuOtQ9SoB99E6UwxBQWGJpLjkuzCFL4JxtC7n
	 fCJ4h2ms/8P97UH/l24uHN+cYN30bBS/W0RmqsfwPEdOV2SOW5wa5pTznw3W+ZfBfJ
	 h8bqFXZFb+SIvzNDiEGrkzuJgiI5nblw9DFL7D5T5hoJs5LZQe5Ez5AROV4gIpHOJ0
	 b9aPJwcharX2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4FCCA81226;
	Tue, 15 Dec 2026 19:47:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D1347D7
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:47:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C333B40C1B
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:47:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mSBL0ytm77Zi for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 19:47:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C7BA540E26
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=jGGx5oNs
Received: from mail-ot1-x334.google.com (mail-ot1-x334.google.com
 [IPv6:2607:f8b0:4864:20::334])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C7BA540E26
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:47:52 +0000 (UTC)
Received: by mail-ot1-x334.google.com with SMTP id
 46e09a7af769-8643d4fae53so481739a34.2
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 11:47:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797364072; x=1797968872;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=5YbIlr82uKNnVdKouWQyv+JXvrO/w1B8iD+XURS9BPo=;
 b=jGGx5oNsRU+zzHdTE+OpWYgEf/caA11Nxc8QzKQpksCbISsCKxAz2eqkbVp6A6MBfs
 GfkUovmYgdoTM5AgsTlVzVhrKfEvkxBwrIy6HP7YZFpIzU/bVyrXUVmYNYWH47DMcJjh
 KSeJX+Cdp60PJdvvCbIpMV2C/xDqwcuWYCKyHckiBVMqYz/jrjJqWwJ4Odl8YyAHmC8X
 ZAeh9zgo5/SKM8HNrj/MaOTPumaRZg7ywje2vzO9E6sq1GZNegxyIolG4sN6AniJ7gZM
 V+m72nWo40XRqBk30r4Qn7/+G/UlH2cdQl0fFa2PP0nfRpqnAKDe70SOBFCJMGrGpF5X
 BZ1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797364072; x=1797968872;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5YbIlr82uKNnVdKouWQyv+JXvrO/w1B8iD+XURS9BPo=;
 b=e2b0z97n9SmmMDWP+Hg0Q4mAKEag8Px9q6qe/0RvLQZKLUqpHq4BshWbrHfrmdpTwD
 CwJNjYn7Ux2fwMIhnDPLOvn+q/hQdnM81U5jHc8rVczICf5Ul+t0fZaEbOomy9nGUEND
 r0gckOQBwbr/b3/9RRd5agV1gSqeGKH/dxo+c0Buk6iGyh6hsNFp9ZI4Z4RwlRvPqaao
 95Kt7B96A5X35MpHNHxTyrD9MZdp2Y3q4VZX/d8qT1vV1/ZIjQ1s6oNCtixslL8lxhQ/
 Nst6OwBdp3BNJWqdGZ3spfKaClrx33+OGiXbs9aola3WYtFuXJtpOmym5YgqQzdqSMu1
 im6Q==
X-Gm-Message-State: AB4q+uHVIcz6XDQXK/YD+eHD6QWCb5/Qog+HI8a4tRfsIC9XryYSsfmS
 K8JKL4pgu5JzkoOqSZ597IaVHTEz3njI2+LwEeBreMSl/khXGnt2UNZLHoU9gbmTKLaPWrFPl1S
 MnqiGH5s=
X-Gm-Gg: AZFdTZfPLpFTkwZyDileyDWL1cBOH5qqGQArcJEq81i01PtEbCKu8LYTLJIm8RSsNaL
 aS/8zbqdr6bx2vUeP7s5T/IsSXd/Xt9NZQAoWel4n6+EY/hWFCr0VuJUjdKpDGV+h7aKD7JSRcw
 GBFt56zpf+PCG6L65ikZX/+r0mTIXaFRXcZYEepGj1+0U+xJ7xaQgk/4rBmQyuvmUvqK/+FlB7I
 eN5SeQgj/MmLJ2jWvoO80wuFB/HP4w8h7r3J/8AHVN+SKYialSDbriJ4O6biepBDTJf3TyzkJoK
 czdYrJsld4xpW0Cw/7aEMao8sZdHJWGN/idW2fA+MfTkZ38RDHzvxSkYl5hThJxJUALkwNbpjQD
 IQ6bQAU57p5XmyfuV0fl323IPMjVxhvhYa8IL2P3OBqQVgnhwlmgy4gb6kcGtCn10d5eU2nbPth
 p5gc/Z9v/fr9p5eCdtNIERS916Hqq/7psqd9buMZbhHcf8k1ke7z0FJxixdLMUSY+uuntpjPjo2
 busRMI6Ve8K6FeeIEHCo7JnmqKdlwZmS8Tzoptce7IvT4ttNnnS0Hx9ck6bT25KiWKnVRJqScUx
 JkpJv0NQ2ucVybgZTRn7IGhJeh8E90hxhXw2+PMGToc7SmNjm4asvIs=
X-Received: by 2002:a05:6820:c3ca:b0:70a:549:292e with SMTP id
 006d021491bc7-71f64bd097cmr127097eaf.28.1797364071771; 
 Tue, 15 Dec 2026 11:47:51 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:aace:f8aa:bd9a:c085])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71e01122e7bsm1665080eaf.7.2026.12.15.11.47.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:47:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/3] binman: etype: xilinx-bootgen: add Zynq-7000 support
From: David Lechner <dlechner@baylibre.com>
To: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Cc: u-boot@lists.u-boot-project.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Miqu=C3=A8l_Raynal?= <miquel.raynal@bootlin.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Tom Rini <trini@konsulko.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261211-zynq7000-signature-v1-3-bc41c11c41fa@bootlin.com>
References: <20261211-zynq7000-signature-v1-0-bc41c11c41fa@bootlin.com>
 <20261211-zynq7000-signature-v1-3-bc41c11c41fa@bootlin.com>
Date: Tue, 15 Dec 2026 13:47:36 -0600
Message-Id: <179736405685.353028.16957627258210272013.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4353; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=CadJhttRMJbbWMQPOvozwcSDg0DRtHMF7g8bRc5C0TU=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrIZlgQbFPLBEjUehGmmDRhExvpnwFSxe6MPNUa
 ohxd0eq0x6JAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCayGZYBYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AKuYIAJHZU3f+PXKU/R/9o8YwPLr4v655lfiumq119pG
 3pY0Qkr7dlfhEJNqkdhVcYV0EdUBkKfJ4eNaiN1y4PJsCXAodly+W8Lk6WndjVntchdhiapX79o
 bAAga9ltYyT+vxz7Q7ors70PEutpECHV17Prt8dUHgFBguvZR83mcriQ0wcdadfpIyyv21dli6c
 4tgODVBK6CcD+7AMqWPnZqAiI0oG93vBpcnlDIa6/DToEkEJ2jNHtkFV5xaNhRnABJ90ga847Gz
 UYE39igX2nss6GI5A74RuZCnZZc4QvFAcPzb1DQBk//qLBPb2C6eGzvKohhY66KVXYe3YZy7Y9s
 /j7M=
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add an 'arch' property selecting the SoC architecture, defaulting to
> 'zynqmp' to preserve the existing behaviour.
> 
> For 'zynq' the PMU firmware is not required and the ZynqMP-only options
> (auth-params, fsbl-config, keysrc-enc and pmufw-filename) are ignored,
> matching what bootgen accepts for the Zynq architecture. Add the 32-bit
> ARM objcopy flags used to wrap the SPL into an ELF for bootgen.

Comments from patch 2 apply here too about ignore vs. warn/error question and
needing test coverage.

> 
> Signed-off-by: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
> ---
>  tools/binman/etype/xilinx_bootgen.py | 62 +++++++++++++++++++++++++++++-------
>  1 file changed, 50 insertions(+), 12 deletions(-)
>
> diff --git a/tools/binman/etype/xilinx_bootgen.py b/tools/binman/etype/xilinx_bootgen.py
> index 3fe1eeea5d6..172783b5140 100644
> --- a/tools/binman/etype/xilinx_bootgen.py
> +++ b/tools/binman/etype/xilinx_bootgen.py
> @@ -19,19 +19,24 @@ from u_boot_pylib import command
>  
>  # pylint: disable=C0103
>  class Entry_xilinx_bootgen(Entry_section):
> -    """Signed SPL boot image for Xilinx ZynqMP devices
> +    """Signed SPL boot image for Xilinx Zynq and ZynqMP devices
>  
>      Properties / Entry arguments:
> -        - auth-params: (Optional) Authentication parameters passed to bootgen
> -        - fsbl-config: (Optional) FSBL parameters passed to bootgen
> -        - keysrc-enc: (Optional) Key source when using decryption engine
> -        - pmufw-filename: Filename of PMU firmware. Default: pmu-firmware.elf
> +        - arch: (Optional) Xilinx SoC architecture. Valid values are 'zynqmp'
> +            (default) and 'zynq'.
> +        - auth-params: (Optional, ZynqMP only) Authentication parameters passed
> +            to bootgen
> +        - fsbl-config: (Optional, ZynqMP only) FSBL parameters passed to bootgen
> +        - keysrc-enc: (Optional, ZynqMP only) Key source when using decryption
> +            engine
> +        - pmufw-filename: (ZynqMP only) Filename of PMU firmware.
> +            Default: pmu-firmware.elf

Since pmufw-filename was in the required properties, it doesn't look like the
default was ever implemented, so we could drop that.

>          - psk-key-name-hint: Name of primary secret key to use for signing the
>                               secondardy public key. Format: .pem file
>          - ssk-key-name-hint: Name of secondardy secret key to use for signing
>                               the boot image. Format: .pem file
>  
> -    The etype is used to create a boot image for Xilinx ZynqMP
> +    The etype is used to create a boot image for Xilinx Zynq and ZynqMP
>      devices.
>  
>      Information for signed images:
> @@ -86,11 +91,32 @@ class Entry_xilinx_bootgen(Entry_section):
>              ...
>          };
>  
> +    For Zynq-7000, select the architecture explicitly and omit the pmufw
> +    firmware and the ZynqMP-only options:
> +
> +    Example node::
> +
> +        spl {
> +            filename = "boot.signed.bin";
> +
> +            xilinx-bootgen {
> +                arch = "zynq";
> +                psk-key-name-hint = "psk0";
> +                ssk-key-name-hint = "ssk0";
> +
> +                u-boot-spl-nodtb {
> +                };
> +                u-boot-spl-dtb {
> +                };
> +            };
> +        };
> +
>      [1] https://docs.xilinx.com/r/en-US/ug1283-bootgen-user-guide/Using-Authentication
>  
>      """
>      def __init__(self, section, etype, node):
>          super().__init__(section, etype, node)
> +        self._arch = None
>          self._auth_params = None
>          self._entries = OrderedDict()
>          self._filename = None
> @@ -101,13 +127,13 @@ class Entry_xilinx_bootgen(Entry_section):
>          self._ssk_key_name_hint = None
>          self.align_default = None
>          self.bootgen = None
> -        self.required_props = ['pmufw-filename',
> -                               'psk-key-name-hint',
> +        self.required_props = ['psk-key-name-hint',
>                                 'ssk-key-name-hint']

Isn't pmufw-filename still required for 'zynqmp'? We can assign it conditionally
based on the selected architecture.

-- 
David Lechner <dlechner@baylibre.com>
