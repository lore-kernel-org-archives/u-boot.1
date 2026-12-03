Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA25606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 18:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kCH/s0ZN;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xHZCN9ia
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B6D4585E35;
	Thu,  3 Dec 2026 18:17:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zTPrttYv2PbM; Thu,  3 Dec 2026 18:17:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 05CAC85E30
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796321828;
	b=f9Yrap3p2piJET7JQjtEdGgJNgP3EyebmSn3INgDtdNv4ztPxot+s5MlaxLvlwmDJVGt
	 Cs4kVtpxGal+fgvyLa0yN0hmuGH1WsY0EQ86b98oQHbNauIV983v2c+LKpB4W3ZYwYfNy
	 C3gb+r2jRNBxU03CNwGL77oRWRFYqwgUEOaA9rG+YeD/PoaTEjJfQCMcfGuV6aFDURpip
	 Taj2HIeyXh8O7YAUST+jqocMFoQEngJTQwIlCXXpbx6Xv3ZLFmqCIQgfw/c7tsHfF0FDm
	 I58/6B0JDsNtTrGiknukO8vUyFi4w4vKTW1bG16k9Qn8F94MN86AzjIbJIAzn2eG2Tw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796321828;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0J6WQ5VwmnAp7UrBDvWJMWnqpk8Tu4p4MbncPFRtru8=;
	b=qGYpS0fQlkLcfIyKVlYbMMOEQbwPO6nAJIS9kaFBCHgxiOoRebrhzxChxDU+XtnUqS8i
	 xth1nrQ9RSDWxbhIhsCTzuBZxsjXumt6emimETHgZRZXQVIce15HIBFeIxTSdNxxKwCJ4
	 Nac08Qmm+5NsrJpuXNgufqL5F8t0dw+VwalLtinAz7RBtUQ72vW0mNDK9zFYgcvFOkjkm
	 wBHhFczFzGM59dTPOfG8H/tWBnmzUSQA+N9olHb4QgVMyDSfTR5wOGQn2zDZRmhfJdQrR
	 ZU5onrN/D/9BxGXfKYwUFM9FFeRsjLRha2J3u8D60MbxYqkbPulf5i6uwLWHSq8h4vw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796321828;
	bh=0J6WQ5VwmnAp7UrBDvWJMWnqpk8Tu4p4MbncPFRtru8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kCH/s0ZNZMSSzH1H4bjjAoHoZA1pG3I/0I7dxO4fTciVhaAmCPDr4K4ui3fZaHeXc
	 8FswrvMKAvW2o+1YOCgvz9Zz+31L2cUniBSfVXCgp3yg7XuMtWn0tYmzwvn/OM5H8/
	 KSaRc2X/W31hOgoVN3+AjsS5yRwI57+jfZLztG4LOVitK5ae+j+ShAyBh3/nOlJkTx
	 gPXDGLEwLI5TD1R5LxGTte4mUuEGu7HY0BEAfBaEBK+GW7R/UusTh/8ZUe/9u5Po0u
	 +TpZNN1JXS9Ww5FzHmBiTicInOEB4VIgSia1z1MEDS6Y0mMLrRaf6WfzgqjuCXiElK
	 sQIpap49H5xiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 05CAC85E30;
	Thu,  3 Dec 2026 18:17:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 680DE40D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:17:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4DDFC60DBB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:17:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uj4_SeYHtzKF for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 18:17:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2992760D9D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=andrew.goodbody@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=xHZCN9ia
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2992760D9D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:17:04 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so9750425e9.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 10:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796321823; x=1796926623;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0J6WQ5VwmnAp7UrBDvWJMWnqpk8Tu4p4MbncPFRtru8=;
 b=xHZCN9iaw/Iiwe001cfsx1kiHWLaedm4kfxqPZsTUQy0+LbkwMKrMXTq6rNM7sFSsL
 TsKCbIKQvXhHwnWhJZifPc/1Bu6iq0WT5ukWDpGWzVQ64V2KyYe1z3QbAEOyROINfUAg
 ZLgzHpjTjZJpgv+grAxaA3LL5bLlaVaB7FZ4QM3nJhM0yaGqiy0ipqJ8NuEHXLDYliY7
 Pk19deis7Lx0dvTG5WC0PP8Fh9f4jGcwWu6iREp6wUov/Q0MALFSMuCgMoHNKS9B9Ndl
 fDq0U8BV69C6JY6f4wObHzjpcSYyfqNpMCpE2/Xw9QAcb27306ijHSDWIZpjDgX/8OUh
 BRZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796321823; x=1796926623;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0J6WQ5VwmnAp7UrBDvWJMWnqpk8Tu4p4MbncPFRtru8=;
 b=R/1jRg27ePDZyudcfCTD+A85EVYCHee6ajF20WufXnMZhBrAa2/9pml2VSqw9d5pJD
 MdxETQZN+XVaUR2ngXjxIjV1vXnCVViVUzzyurqrK7fJgjwc2S6SRtGvpEHJ9ML6lSx8
 07f3HPF10mKp8mYmsjU1Z31socU2KRqpnLcddRTnielKmiPlXmvvYGzLQqmPA1tIVNSl
 LNoqCRSDlwu4Sqrxgw42qwYtJOUvk1qRaN/edkxzhASwKb5+VNm9V2PTu9azQfBwBLiF
 k8r2Q/Ta+4MuTyDYdf47drnvT8aRQP5ddaBHz3xve6oz4ibsn9DFX4CaP2KSTo83XoIq
 Og4Q==
X-Gm-Message-State: APuU4Z+7akN5IVUzcHkj14tjWAnhajxsRvbWEknwRHPGR3rYHTG5qvDQ
 40rihdSZmFyHRafcnHmGDk1Dick7grjKv38VTX+zjNFVOSRy2OQkbMuwXpIQnP12U0DebdhSX3B
 AUsgCEDs=
X-Gm-Gg: AZFdTZdpDmwSEe0l2+RMGMOChCO9l/Fnd1JLWvx6yLM3ZCi1jXMoX+YbLU2D7i5oe6S
 L1CSYZEzYo5W0eZ0kMh8t5I6ouhYoxSjPnnl7kC+r8UDFaHkcrRm7mEU53md7ULC9Xh7hxbwl29
 6AbFofgX2pnhzEZAiEc7PF+E2Yx3hwOSt8GBs09dMJkLyFyd/QnlNYfj8vP3vTIUypr/aWGjX/b
 BmE20+xaqScJr/HoYVcr+znJX1gdXDBqApv610pP+rDHu7ts0cOhjT9YKwnJArayK2Hwt/Euqe9
 BI6tF8EL9WEAploRL1YgiPUDj+pK8taJ7/VQLiA45RfvdGYKSORd03KIY5VCZna1cY8msoY0CAD
 K/Ui7DGfNler9AGM8O7fVbaPfAP//ee3hp4ddMTEkMPv7Aw8eDGxVL2WwmretLdHx1WpVjjAyeu
 78Bf1VaCpOqCp4uXCcAcHgjl1KdlHpbSA9Jy8y755mMOsPFePv6v+Q3bWcdPcW0NQQtNR2XMo6j
 z5GJFP+Q01zB9Km4pc2qEObw6I1krbNxrFwkhrlyMDLNJkM7XgvGpRVkcYhK0yGZTBVcdRyva5P
 zd7Io2xvVb+ofQ7He5FXG/ddweSMoz5rwhjC5jVTyFgSME0bjdxXwFcxNYW54v0tN32OHgOpKR4
 JBChoYpWh/ytz+mJk3pS0CS97z6Q=
X-Received: by 2002:a05:600c:4f84:b0:4a2:526b:d40f with SMTP id
 5b1f17b1804b1-4bbe18feb4bmr64015685e9.0.1796321822109; 
 Thu, 03 Dec 2026 10:17:02 -0800 (PST)
Received: from ?IPV6:2a0a:ef40:ee3:3401:cbd8:c469:ebff:b22d?
 ([2a0a:ef40:ee3:3401:cbd8:c469:ebff:b22d])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe005fa80sm91317665e9.8.2026.12.03.10.17.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 10:17:01 -0800 (PST)
Message-ID: <6fbf4a43-27ac-48f7-aa3c-15437903ede2@linaro.org>
Date: Thu, 3 Dec 2026 18:17:00 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 15/15] test: Ensure ext4 file system is truly clean on
 creation
To: David Lechner <dlechner@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Kory Maincent
 <kory.maincent@bootlin.com>, Linus Walleij <linusw@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Tom Rini
 <trini@konsulko.com>, Anshul Dalal <anshuld@ti.com>,
 Alexey Charkov <alchark@flipper.net>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Carlo Caione <ccaione@baylibre.com>, Yao Zi <me@ziyao.cc>,
 Michal Simek <michal.simek@amd.com>,
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>
References: <20261116-qcheck_fix-v3-0-b6cf7e96944b@linaro.org>
 <20261116-qcheck_fix-v3-15-b6cf7e96944b@linaro.org>
 <179625390691.3586051.939584829745538145.b4-review@b4>
Content-Language: en-GB
From: Andrew Goodbody <andrew.goodbody@linaro.org>
In-Reply-To: <179625390691.3586051.939584829745538145.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02/12/2026 23:25, David Lechner wrote:
>> Force a run of fsck on the newly created ext4 file system to remove the
>> orphaned file that is present despite being marked clean. If this is not
>> done the integrity tests will fail as they will detect the presence of
>> this orphaned file.
>>
>> Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
>> ---
>>   test/py/tests/fs_helper.py | 4 ++++
>>   1 file changed, 4 insertions(+)
>>
>> diff --git a/test/py/tests/fs_helper.py b/test/py/tests/fs_helper.py
>> index e3824b2c1fd..48b047aeefd 100644
>> --- a/test/py/tests/fs_helper.py
>> +++ b/test/py/tests/fs_helper.py
>> @@ -250,6 +250,10 @@ def mk_fs(config, fs_type, size, prefix, src_dir=None, fs_img=None, quiet=False)
>>                                         shell=True).decode()
>>               if 'metadata_csum' in sb_content:
>>                   check_call(f'tune2fs -O ^metadata_csum {fs_img}', shell=True)
>> +            # Cannot use check_call here as it will return an exit code of 1
> 
> Should we check the return of call() `not in (0, 1)` and raise an error if it
> is? Otherwise other errors could be silently ignored.
The test will fail if fsck does not work as expected so the error would 
not be ignored but this would help to localise the problem so OK. There 
will be a V4 soon.

Andrew
