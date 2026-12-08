Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15C8606A33E
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 15:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CBmK0DjE;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gpkHrtGN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B2D5C80F45;
	Tue,  8 Dec 2026 15:01:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1pZ8b2P9Fqhl; Tue,  8 Dec 2026 15:01:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B9ABA80F9F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796742118;
	b=qyiBL3w3GMcU+7V6ZgD8Oadot6mHzDbyRtNTgOhqY//EA/AhOZyIiQjLPoKeoABhBZxs
	 UfsCNqbyj3wpTlDVre6byAe+Alxfrcy5zMTIMBHZW9kKB6PuHJW7fx1dVS2VPBzoITCtZ
	 61s4KBUk4axMxlDuEgpi1/GgJTVrrzzgSrpP66TY1tSy882TMSGNak0YP2aFrnar7AeHj
	 3a7LpT3DecQ/yPEkTmbfQxTuuHtlKcv8OJUzzoq6CIjeUd4wgeHaSRY3Qfs706JcUACnG
	 q+8q/k50GRz4IItfjk9Wa8lxX1gm51Q/Fv9oszS62Vzellf5ZJjA0rObtNcpm6AAWmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796742118;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=gtPyD3RT+ekwy8F3THqXteOzEpBtGX28imovItJNgSA=;
	b=ds9rxOq54ZZH5X0ZJcB2ufYRTevYD4XJNLwsHVYpz2hPMLM2e23JZUKa8Hne9j2VfvVs
	 9yfQPqwUKoGf7mB1Cnfc9RQLdg463NlVPmkvRcV/LF9vzV3cD/GjVIiyTA6QPkK0r36u2
	 smL7+mLkgNBRR3xdYegdl3wfL+v7H24oFxPvobEeSlCOiu0AwDebQpCpkJP/Il6CIklmk
	 fAMYtPYQg+H45nF0n9Y0Yy11s4AEm2gu+i+Zf6SLKrApWOS+ApPS22NaNVB92FLpI5hOT
	 UV0QGklMlHo4kMEqRUJQftdZ42vif7CbaUcXzWgQEJAVKZk2AxZ03qBYiBtzqurcfrw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796742118;
	bh=gtPyD3RT+ekwy8F3THqXteOzEpBtGX28imovItJNgSA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CBmK0DjEosDQY+HNs1Nr0/MB8+Nk/dof4oo2/IFJv7JiSdZe443AVkGKbwli7h9rC
	 11TQ3U3or38Hky8vx35jebs+1R+y+JTNWzY0lXtxzRdj4pCkkSBNSQViTA9skLY+7D
	 O4wdajXmFDwLzVlZ0Mjw5dwVYih4Q4Oweu09c/wPjVna0Fb8pmwbak/8YSHoVwexUN
	 TKPlSlPiav63bpCpNvRKjvvVKdW8r6hPYf06ToHYs73CzuyTpU9fTipCKuvRoKJ+e+
	 oYHfzlx9FLKyU9kvvnh/I2IjXQSWevqjJyAIJ7L+RbIEj/m6Uq/y2JxO+IPYaN5FpU
	 6RcgNGO/ou2UQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B9ABA80F9F;
	Tue,  8 Dec 2026 15:01:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 475E81C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:01:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 447D5606CA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:01:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1ODec4K8BtGO for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:01:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D313760698
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=andrew.goodbody@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=gpkHrtGN
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D313760698
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:01:55 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4ad6219f7d8so3750027f8f.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 07:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796742113; x=1797346913;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gtPyD3RT+ekwy8F3THqXteOzEpBtGX28imovItJNgSA=;
 b=gpkHrtGNdx8IQ5nUXviV2209GxWparSOOs6ePA9HNeaqsnazjykBB2R4lnuiLxuudf
 fOCDDFtBXhJIWfhxAjHTVvXf67wWIodwAdURTFRFUcmTHqi9or8rgRCXtzABewb3c0vK
 j3qTkPPeVxl/0y8yFkx+ec8XueKwRcPDcSW+e8XQ4/FnPX38dsQxox85mXUuaJ+qz1m9
 psXiHzRWkqv8lxJiRukWT5IZ9fBQK0mshMSwMewijYhDuq9Mg0J/9C9JRnWl48s6ODNf
 iCGXMGFo9onv5LI+gN5th1aKwI7oaVU5uJWQzeuO/CYDjaYGpXaA/7JpXKQ+2ZMF8ds4
 lFoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796742113; x=1797346913;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gtPyD3RT+ekwy8F3THqXteOzEpBtGX28imovItJNgSA=;
 b=iErpNKKJ5GuGCX5W+AsnMhPX4GeQgsZismMaKLW+7oob7YSCP9MMEH/KLoxZe6wwep
 WGnCzL6FvljDwB0Xs6dCVLNPkmpBg2WUOLKJizBTAew8zqzmCY/qI3mvYnjHJF107+zg
 ZIfWbQlUGXJoVf822+gyuwO0rC2pS8E4BP7/j0FCiOy1dV+n/Y8/QEDwcsKtwFu0lkRZ
 LQgaHPXj7XVb5gPUBKna+HYDt0liyjN6hNNwxb1RUm5+/ivkXzJEiWhIJ2M16M14BiD3
 sE0yxyQbZSO7/IeGfHtTn3frOIeAOzDoMc+TogL6UObpb1ptyFc1PmZ3B58fQ+wfYNZw
 Sf1g==
X-Gm-Message-State: AB4q+uGFHh597k6xyXXqpvSeFLkcxckrUX7YiC4UYxBJsPG6RRg566Xb
 c1E8RHoTCy1Wwx8rZwSxLNtDvUBcOiB5RjZwbu/zsC80EWKc+D8jOYj1MV72hQ3A3yw=
X-Gm-Gg: AZFdTZeJyCKdY5S0Tb8+k7EVh7LCNLn0zx7gBb2dBOO6L54rvgkYXxGbZUM/hAbetk0
 iNRux3ip9Ll6sjhzEUnPPkvisgmwnD/VDqhKhPTg6xsmluIg+ypHqFI/IpEnZv/04pJtiDupoNW
 pXkkGLjGHnk4DtT2dqKPIMIkEre6IBSvoa46XbesWBR2b7zmNA2RkiXb6harB3k/c4RM//HMn3c
 1wi6mYm7fJcnG3h52rt1wHrD8Y7wrpY23hw9dpmb0kvjHivSM6NF+t+iJstceoy8frly1Barcj8
 5R9ec/WdDxZDTS6Rj+cwDxbgGxOKDLP92WspRSF/369qPvtcFDjb/hUJRz91xX+DSN9l4NYz9Xm
 XzHmVHn20ePcmUtN3OplB6RFjkFG/u68xA4tDoEtO7H6FC7GKT8bsPgeEOOqwRciAS9daKzwfmk
 aT4abzJi42qb71sbiQocQNfpzgAc47KD9AKv1d+dPaWaTzQ1QLqloi7NEq2k/urLrqCjpdZfGda
 T0lGLYvmqcuAYXlJYcbSe1M0sYrzf3w+2+oy9cRXAoe/fk5tywUmxnlqe9s+b2Yr/1uONRiWwoi
 uF0dlwCq6EloDgvg7dLIQ/RILTkDaX8mM/ttpkw5lvjBRxqbZbdip5CTaSMcO2qqDdzQ/TObeMZ
 DLG2NmQ==
X-Received: by 2002:a05:6000:2c13:b0:4aa:874c:a1c7 with SMTP id
 ffacd0b85a97d-4d1eb1255a7mr28205426f8f.43.1796742113270; 
 Tue, 08 Dec 2026 07:01:53 -0800 (PST)
Received: from ?IPV6:2a0a:ef40:ee3:3401:e631:1ac1:6417:ed71?
 ([2a0a:ef40:ee3:3401:e631:1ac1:6417:ed71])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0f6sm26344517f8f.31.2026.12.08.07.01.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 07:01:52 -0800 (PST)
Message-ID: <1b1d0d37-1d96-4564-990a-6cd619c7550c@linaro.org>
Date: Tue, 8 Dec 2026 15:01:51 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] test: Add more tools tests to CI
To: Tom Rini <trini@konsulko.com>,
 Markus Niebel <Markus.Niebel@ew.tq-group.com>,
 Fabio Estevam <festevam@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Quentin Schulz <quentin.schulz@cherry.de>
References: <20261123-ci_more_tests-v1-1-52e9984f42cb@linaro.org>
 <20261205155426.GA2656162@bill-the-cat>
 <a14cc0aa-4533-4036-a968-d6c0cf1d76e2@linaro.org>
 <20261207163158.GJ3176972@bill-the-cat>
Content-Language: en-GB
From: Andrew Goodbody <andrew.goodbody@linaro.org>
In-Reply-To: <20261207163158.GJ3176972@bill-the-cat>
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 16:31, Tom Rini wrote:
> On Mon, Dec 07, 2026 at 02:53:21PM +0000, Andrew Goodbody wrote:
>> On 05/12/2026 15:54, Tom Rini wrote:
>>> On Mon, Nov 23, 2026 at 03:19:18PM +0000, Andrew Goodbody wrote:
>>>
>>>> 'make check' runs various tools tests that were not being run by the CI
>>>> scripts. Add the missing tests to the CI scripts so that CI will be a
>>>> complete super set of the local test runs such as by 'make check'.
>>>>
>>>> Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
>>>> ---
>>>> This patch is in response to Tom asking what is tested by 'make check'
>>>> that is not tested by CI. This is the simple answer that shows what
>>>> tests are not being run by CI. This does not claim to say whether these
>>>> tests are actually useful or not.
>>>> ---
>>>>    .azure-pipelines.yml | 4 ++++
>>>>    .gitlab-ci.yml       | 4 ++++
>>>>    2 files changed, 8 insertions(+)
>>>
>>> Unfortunately, today on next this now fails in CI:
>>> https://git.u-boot-project.org/u-boot/u-boot/-/jobs/165564
>>> https://git.u-boot-project.org/u-boot/u-boot/-/jobs/165565
>>> and it looks generic enough I expect Azure to fail too.
>> Broken by
>> Commit 654a4823ee79 "board: tqma6: add support for variants with i.MX6DP/QP
>> CPU"
>>
>> It is missing a file
>>
>> $ cat configs/tqma6qp_mba6_uuu_defconfig
>> #include <configs/tqma6qp_mba6_defconfig>
>> #include <configs/tqma6_mba6_uuu.config>
>> $ ls -al configs/tqma6qp_mba6_defconfig
>> -rw-rw-r-- 1 andrew andrew 126 Dec  7 11:34 configs/tqma6qp_mba6_defconfig
>> $ ls -al configs/tqma6_mba6_uuu.config
>> ls: cannot access 'configs/tqma6_mba6_uuu.config': No such file or directory
> 
> Ah, OK. Adding the commit authors to fix the missing file. But, any
> ideas on how to make this a fatal error intentionally, in the future?
Digging into this a bit more. The broken commit missing a file is the 
cause of the CI failure coupled with some strange behaviour from 
buildman. buildman attempts to build its list of boards and seems to 
abort early in the failing case, presumably as a result of the broken 
defconfig. However I do not understand why this did not show up earlier 
nor why I cannot reproduce it locally, I can only make it happen in CI.
As for making it fatal, the buildman line in question has a 'set -e' 
placed after it which seems deliberate from the commit that put it 
there, but there is not an explanation why.

Commit b6d4e0850bc3 "CI: Move to Ubuntu 2022.04 "Jammy" for CI base"

Locally buildman complains about the broken defconfig but continues to 
run and finish the 'tools-only' build. In CI buildman exits with "No 
matching boards found" and its board.cfg file is half the size it should 
be and does not contain the tools-only entry. This failure to build 
tools-only then results in not finding the 'QUIET_NOTFOUND' symbol.

It would be good if either buildman definitively had a way to detect and 
report a broken defconfig and that it would be caught by the scripts or 
else would definitively not fail to build the requested board when an 
unrelated board's defconfig is broken. Preferably both.

Andrew

Andrew
